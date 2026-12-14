(import '[java.io File]
        '[java.nio.charset StandardCharsets]
        '[java.nio.file Files])
(require '[clojure.string :as str])

(load-file (.getPath (File. (.getParentFile (.getCanonicalFile (File. ^String *file*))) "code.clj")))

(let [args (vec *command-line-args*)]
  (when (< (count args) 1)
    (binding [*out* *err*]
      (println "Usage: clojure -M test.clj <input_file>"))
    (System/exit 1))
  (let [lines (Files/readAllLines (.toPath (File. ^String (nth args 0))) StandardCharsets/UTF_8)
        out-lines (transient [])]
    (doseq [^String raw lines]
      (let [line (str/trim raw)]
        (when (and (not (str/blank? line)) (not (str/starts-with? line "#")))
          (conj! out-lines (evaluate-line line)))))
    (println (str/join "\n" (persistent! out-lines)))))
