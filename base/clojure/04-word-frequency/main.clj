(import '[java.io File]
        '[java.nio.charset StandardCharsets]
        '[java.nio.file Files]
        '[java.util ArrayList Arrays Collections Comparator HashMap Map$Entry])

(let [args (vec *command-line-args*)]
  (when (< (count args) 1)
    (binding [*out* *err*]
      (println "Usage: clojure -M main.clj <input_file> [top_n]"))
    (System/exit 1))
  (let [input-path ^String (nth args 0)
        top-n (if (>= (count args) 2)
                (Integer/parseInt (nth args 1))
                10)
        ^bytes data (Files/readAllBytes (.toPath (File. input-path)))
        n (alength data)
        counts (HashMap.)]
    (loop [i 0
           wlen 0
           total (long 0)
           ^bytes buf (byte-array 64)]
      (if (< i n)
        (let [b (bit-and (int (aget data i)) 0xFF)]
          (if (or (and (>= b 65) (<= b 90))
                  (and (>= b 97) (<= b 122)))
            (let [lb (if (<= b 90) (+ b 32) b)
                  ^bytes nbuf (if (= wlen (alength buf))
                                (Arrays/copyOf buf (* 2 (alength buf)))
                                buf)]
              (aset nbuf wlen (unchecked-byte lb))
              (recur (inc i) (inc wlen) total nbuf))
            (if (> wlen 0)
              (let [word (String. buf (int 0) (int wlen) StandardCharsets/US_ASCII)
                    prev (int (.getOrDefault counts word 0))]
                (.put counts word (inc prev))
                (recur (inc i) 0 (inc total) buf))
              (recur (inc i) 0 total buf))))
        (do
          (when (> wlen 0)
            (let [word (String. buf (int 0) (int wlen) StandardCharsets/US_ASCII)
                  prev (int (.getOrDefault counts word 0))]
              (.put counts word (inc prev))))
          (let [final-total (if (> wlen 0) (inc total) total)
                entries (ArrayList. (.entrySet counts))]
            (Collections/sort
              entries
              (reify Comparator
                (compare [_ a b]
                  (let [^Map$Entry ea a
                        ^Map$Entry eb b
                        cmp (Integer/compare (int (.getValue eb)) (int (.getValue ea)))]
                    (if (not= cmp 0)
                      cmp
                      (.compareTo ^String (.getKey ea) ^String (.getKey eb)))))))
            (let [limit (Math/min (Math/max 0 top-n) (.size entries))
                  sb (StringBuilder.)]
              (dotimes [k limit]
                (let [^Map$Entry e (.get entries k)]
                  (.append sb (.getKey e))
                  (.append sb \space)
                  (.append sb (.getValue e))
                  (.append sb \newline)))
              (.append sb (str "total " final-total " unique " (.size counts)))
              (println (.toString sb)))))))))
