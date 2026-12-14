(import '[java.io File]
        '[java.nio.charset StandardCharsets]
        '[java.nio.file Files OpenOption]
        '[java.util ArrayList Locale]
        '[java.util.concurrent Callable Executors Future]
        '[java.util.concurrent.atomic AtomicInteger])

(defn clamp-int ^long [^long v ^long lo ^long hi]
  (cond
    (< v lo) lo
    (> v hi) hi
    :else v))

(defn parse-p6-header [^bytes raw]
  (let [len (alength raw)
        tokens (ArrayList. 4)]
    (loop [index 0]
      (if (and (< (.size tokens) 4) (< index len))
        (let [idx1 (loop [i index]
                     (if (and (< i len)
                              (let [b (bit-and (int (aget raw i)) 0xFF)]
                                (or (= b 32) (= b 9) (= b 10) (= b 13))))
                       (recur (inc i))
                       i))]
          (if (and (< idx1 len) (= (bit-and (int (aget raw idx1)) 0xFF) 35))
            (let [idx2 (loop [i idx1]
                         (if (and (< i len) (not= (bit-and (int (aget raw i)) 0xFF) 10))
                           (recur (inc i))
                           i))]
              (recur idx2))
            (let [start idx1
                  idx2 (loop [i idx1]
                         (if (and (< i len)
                                  (let [b (bit-and (int (aget raw i)) 0xFF)]
                                    (and (not= b 32) (not= b 9) (not= b 10) (not= b 13) (not= b 35))))
                           (recur (inc i))
                           i))]
              (when (> idx2 start)
                (.add tokens (String. raw (int start) (int (- idx2 start)) StandardCharsets/US_ASCII)))
              (recur idx2))))
        (do
          (when (or (< (.size tokens) 4)
                    (not= (.get tokens 0) "P6")
                    (not= (Integer/parseInt (.get tokens 3)) 255))
            (throw (IllegalArgumentException. "Expected binary P6 PPM with maxval 255")))
          {:width (Integer/parseInt (.get tokens 1))
           :height (Integer/parseInt (.get tokens 2))
           :offset (inc index)})))))

(defn run-rows [workers row-count row-fn]
  (if (<= workers 1)
    (dotimes [y row-count]
      (row-fn y))
    (let [n-threads (Math/min (int workers) (Math/max 1 (int row-count)))
          next-row (AtomicInteger. 0)
          executor (Executors/newFixedThreadPool n-threads)]
      (try
        (let [tasks (ArrayList. n-threads)]
          (dotimes [_ n-threads]
            (.add tasks
                  (reify Callable
                    (call [_]
                      (loop []
                        (let [y (.getAndIncrement next-row)]
                          (when (< y row-count)
                            (row-fn y)
                            (recur))))
                      nil))))
          (doseq [^Future f (.invokeAll executor tasks)]
            (.get f)))
        (finally
          (.shutdown executor))))))

(defn rgb-to-gray [^bytes raw ^long offset ^long in-count ^doubles gray]
  (dotimes [i in-count]
    (let [p (+ offset (* i 3))
          r (bit-and (int (aget raw p)) 0xFF)
          g (bit-and (int (aget raw (+ p 1))) 0xFF)
          b (bit-and (int (aget raw (+ p 2))) 0xFF)]
      (aset gray i (+ (* 0.299 r) (* 0.587 g) (* 0.114 b))))))

(defn bilinear-row [^long dy ^long in-w ^long in-h ^long out-w ^long out-h ^doubles gray ^doubles resized]
  (let [sy (if (> out-h 1) (/ (* (double dy) (double (dec in-h))) (double (dec out-h))) 0.0)
        y0 (long (Math/floor sy))
        y1 (Math/min (inc y0) (dec in-h))
        fy (- sy (double y0))
        one-minus-fy (- 1.0 fy)
        row-y0 (* y0 in-w)
        row-y1 (* y1 in-w)
        out-row (* dy out-w)]
    (dotimes [dx out-w]
      (let [sx (if (> out-w 1) (/ (* (double dx) (double (dec in-w))) (double (dec out-w))) 0.0)
            x0 (long (Math/floor sx))
            x1 (Math/min (inc x0) (dec in-w))
            fx (- sx (double x0))
            one-minus-fx (- 1.0 fx)
            v (+ (* one-minus-fx one-minus-fy (aget gray (+ row-y0 x0)))
                 (* fx one-minus-fy (aget gray (+ row-y0 x1)))
                 (* one-minus-fx fy (aget gray (+ row-y1 x0)))
                 (* fx fy (aget gray (+ row-y1 x1))))]
        (aset resized (+ out-row dx) v)))))

(defn blur-row [^long y ^long out-w ^long out-h ^doubles weights ^doubles resized ^doubles blurred]
  (let [out-row (* y out-w)
        max-x (dec out-w)
        max-y (dec out-h)]
    (dotimes [x out-w]
      (let [acc (loop [ky -2 sum 0.0]
                  (if (<= ky 2)
                    (let [sy (* (clamp-int (+ y ky) 0 max-y) out-w)
                          wy (aget weights (+ ky 2))
                          row-acc (loop [kx -2 rsum 0.0]
                                    (if (<= kx 2)
                                      (let [sx (clamp-int (+ x kx) 0 max-x)]
                                        (recur (inc kx)
                                               (+ rsum (* (aget resized (+ sy sx)) wy (aget weights (+ kx 2))))))
                                      rsum))]
                      (recur (inc ky) (+ sum row-acc)))
                    sum))]
        (aset blurred (+ out-row x) (/ acc 256.0))))))

(defn sobel-row [^long y ^long out-w ^long out-h ^doubles blurred ^doubles edges]
  (let [max-x (dec out-w)
        max-y (dec out-h)
        ym1 (* (clamp-int (dec y) 0 max-y) out-w)
        y0 (* y out-w)
        yp1 (* (clamp-int (inc y) 0 max-y) out-w)]
    (dotimes [x out-w]
      (let [xm1 (clamp-int (dec x) 0 max-x)
            xp1 (clamp-int (inc x) 0 max-x)
            gx (+ (- (aget blurred (+ ym1 xm1)))
                  (aget blurred (+ ym1 xp1))
                  (* -2.0 (aget blurred (+ y0 xm1)))
                  (* 2.0 (aget blurred (+ y0 xp1)))
                  (- (aget blurred (+ yp1 xm1)))
                  (aget blurred (+ yp1 xp1)))
            gy (+ (- (aget blurred (+ ym1 xm1)))
                  (* -2.0 (aget blurred (+ ym1 x)))
                  (- (aget blurred (+ ym1 xp1)))
                  (aget blurred (+ yp1 xm1))
                  (* 2.0 (aget blurred (+ yp1 x)))
                  (aget blurred (+ yp1 xp1)))]
        (aset edges (+ y0 x) (Math/hypot gx gy))))))

(let [args (vec *command-line-args*)]
  (when (< (count args) 4)
    (binding [*out* *err*]
      (println "Usage: clojure -M main.clj <input_ppm> <output_pgm> <out_width> <out_height> [workers]"))
    (System/exit 1))
  (let [input-path ^String (nth args 0)
        output-path ^String (nth args 1)
        out-w (Integer/parseInt (nth args 2))
        out-h (Integer/parseInt (nth args 3))
        workers (if (>= (count args) 5)
                  (Math/max 1 (Integer/parseInt (nth args 4)))
                  1)
        ^bytes raw (Files/readAllBytes (.toPath (File. input-path)))
        header (parse-p6-header raw)
        in-w (long (:width header))
        in-h (long (:height header))
        offset (long (:offset header))
        in-count (* in-w in-h)
        ^doubles gray (double-array in-count)
        out-count (* out-w out-h)
        ^doubles resized (double-array out-count)
        ^doubles weights (double-array [1.0 4.0 6.0 4.0 1.0])
        ^doubles blurred (double-array out-count)
        ^doubles edges (double-array out-count)]
    (rgb-to-gray raw offset in-count gray)
    (run-rows workers out-h #(bilinear-row % in-w in-h out-w out-h gray resized))
    (run-rows workers out-h #(blur-row % out-w out-h weights resized blurred))
    (run-rows workers out-h #(sobel-row % out-w out-h blurred edges))
    (let [[min-val max-val]
          (loop [i 0
                 mn Double/POSITIVE_INFINITY
                 mx Double/NEGATIVE_INFINITY]
            (if (< i out-count)
              (let [mag (aget edges i)]
                (recur (inc i) (Math/min mn mag) (Math/max mx mag)))
              [mn mx]))
          header-bytes (.getBytes (str "P5\n" out-w " " out-h "\n255\n") StandardCharsets/US_ASCII)
          hlen (alength header-bytes)
          ^bytes out-bytes (byte-array (+ hlen out-count))
          span (- max-val min-val)]
      (System/arraycopy header-bytes 0 out-bytes 0 hlen)
      (let [[min-byte max-byte pixel-sum]
            (loop [i 0
                   mn 255
                   mx 0
                   psum (long 0)]
              (if (< i out-count)
                (let [v (if (< span 1e-12)
                          0
                          (clamp-int (long (Math/floor (+ (/ (* (- (aget edges i) min-val) 255.0) span) 0.5))) 0 255))]
                  (aset out-bytes (+ hlen i) (unchecked-byte v))
                  (recur (inc i) (Math/min mn (int v)) (Math/max mx (int v)) (+ psum v)))
                [mn mx psum]))
            mean (/ (double pixel-sum) (double out-count))]
        (Files/write (.toPath (File. output-path)) out-bytes (make-array OpenOption 0))
        (println (str "dimensions " out-w "x" out-h
                      " min " min-byte
                      " max " max-byte
                      " mean " (String/format Locale/US "%.4f" (object-array [(Double/valueOf mean)]))
                      " sum " pixel-sum))
        (flush)))))
