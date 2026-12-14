(import '[java.io File]
        '[java.nio.file Files]
        '[java.util Locale])

(load-file (.getPath (File. (.getParentFile (.getCanonicalFile (File. ^String *file*))) "code.clj")))

(defn fmt-f6 [^double v]
  (let [normalized (if (< (Math/abs v) 1e-12) 0.0 v)]
    (String/format Locale/US "%.6f" (object-array [(Double/valueOf normalized)]))))

(let [args (vec *command-line-args*)]
  (when (< (count args) 1)
    (binding [*out* *err*]
      (println "Usage: clojure -M test.clj <input_file>"))
    (System/exit 1))
  (let [^bytes data (Files/readAllBytes (.toPath (File. ^String (nth args 0))))
        pos-arr (int-array 1)
        n-tok (next-token data pos-arr)]
    (when (nil? n-tok)
      (System/exit 1))
    (let [n (Integer/parseInt n-tok)
          cnt (* n n)
          ^doubles a (double-array cnt)
          ^doubles b (double-array cnt)]
      (dotimes [i cnt]
        (let [tok (next-token data pos-arr)]
          (when (nil? tok) (System/exit 1))
          (aset a i (Double/parseDouble tok))))
      (dotimes [i cnt]
        (let [tok (next-token data pos-arr)]
          (when (nil? tok) (System/exit 1))
          (aset b i (Double/parseDouble tok))))
      (let [{:keys [size trace sum corners]} (multiply-matrices n a b)]
        (println (str "size " size))
        (println (str "trace " (fmt-f6 trace)))
        (println (str "sum " (fmt-f6 sum)))
        (println (str "corners "
                      (fmt-f6 (nth corners 0)) " "
                      (fmt-f6 (nth corners 1)) " "
                      (fmt-f6 (nth corners 2))))))))
