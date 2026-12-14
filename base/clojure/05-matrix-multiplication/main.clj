(import '[java.io File]
        '[java.nio.charset StandardCharsets]
        '[java.nio.file Files]
        '[java.util Locale])

(defn next-token [^bytes data ^ints pos-arr]
  (let [len (alength data)]
    (loop [i (aget pos-arr 0)]
      (if (and (< i len)
               (let [c (bit-and (int (aget data i)) 0xFF)]
                 (or (= c 32) (= c 9) (= c 10) (= c 13))))
        (recur (inc i))
        (if (>= i len)
          (do
            (aset pos-arr 0 i)
            nil)
          (let [start i]
            (loop [j i]
              (if (and (< j len)
                       (let [c (bit-and (int (aget data j)) 0xFF)]
                         (and (not= c 32) (not= c 9) (not= c 10) (not= c 13))))
                (recur (inc j))
                (do
                  (aset pos-arr 0 j)
                  (String. data (int start) (int (- j start)) StandardCharsets/US_ASCII))))))))))

(defn fmt-f6 [^double v]
  (let [normalized (if (< (Math/abs v) 1e-12) 0.0 v)]
    (String/format Locale/US "%.6f" (object-array [(Double/valueOf normalized)]))))

(defn mat-mul [n ^doubles a ^doubles b ^doubles c]
  (dotimes [i n]
    (let [i-row (* i n)]
      (dotimes [k n]
        (let [aik (aget a (+ i-row k))
              k-row (* k n)]
          (dotimes [j n]
            (let [idx (+ i-row j)]
              (aset c idx (+ (aget c idx) (* aik (aget b (+ k-row j))))))))))))

(let [args (vec *command-line-args*)]
  (when (< (count args) 1)
    (binding [*out* *err*]
      (println "Usage: clojure -M main.clj <input_file>"))
    (System/exit 1))
  (let [^bytes data (Files/readAllBytes (.toPath (File. ^String (nth args 0))))
        pos-arr (int-array 1)
        n-tok (next-token data pos-arr)]
    (when (nil? n-tok)
      (System/exit 1))
    (let [n (Integer/parseInt n-tok)
          cnt (* n n)
          ^doubles a (double-array cnt)
          ^doubles b (double-array cnt)
          ^doubles c (double-array cnt)]
      (dotimes [i cnt]
        (let [tok (next-token data pos-arr)]
          (when (nil? tok) (System/exit 1))
          (aset a i (Double/parseDouble tok))))
      (dotimes [i cnt]
        (let [tok (next-token data pos-arr)]
          (when (nil? tok) (System/exit 1))
          (aset b i (Double/parseDouble tok))))
      (mat-mul n a b c)
      (let [trace (loop [i 0 acc 0.0]
                    (if (< i n)
                      (recur (inc i) (+ acc (aget c (+ (* i n) i))))
                      acc))
            total-sum (loop [i 0 acc 0.0]
                        (if (< i cnt)
                          (recur (inc i) (+ acc (aget c i)))
                          acc))
            mid (quot n 2)]
        (println (str "size " n))
        (println (str "trace " (fmt-f6 trace)))
        (println (str "sum " (fmt-f6 total-sum)))
        (println (str "corners "
                      (fmt-f6 (aget c 0)) " "
                      (fmt-f6 (aget c (+ (* mid n) mid))) " "
                      (fmt-f6 (aget c (dec cnt)))))))))
