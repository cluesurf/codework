(import '[java.io File]
        '[java.nio.file Files])

(load-file (.getPath (File. (.getParentFile (.getCanonicalFile (File. ^String *file*))) "code.clj")))

(let [args (vec *command-line-args*)]
  (when (< (count args) 1)
    (binding [*out* *err*]
      (println "Usage: clojure -M test.clj <input_file> [top_n]"))
    (System/exit 1))
  (let [input-path ^String (nth args 0)
        top-n (if (>= (count args) 2)
                (Integer/parseInt (nth args 1))
                10)
        ^bytes data (Files/readAllBytes (.toPath (File. input-path)))
        {:keys [top total unique]} (word-frequencies data top-n)
        sb (StringBuilder.)]
    (doseq [[word cnt] top]
      (.append sb word)
      (.append sb \space)
      (.append sb cnt)
      (.append sb \newline))
    (.append sb (str "total " total " unique " unique))
    (println (.toString sb))))
