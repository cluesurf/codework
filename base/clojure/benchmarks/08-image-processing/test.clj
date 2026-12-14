(import '[java.io File]
        '[java.nio.file Files OpenOption]
        '[java.util Locale])

(load-file (.getPath (File. (.getParentFile (.getCanonicalFile (File. ^String *file*))) "code.clj")))

(let [args (vec *command-line-args*)]
  (when (< (count args) 4)
    (binding [*out* *err*]
      (println "Usage: clojure -M test.clj <input_ppm> <output_pgm> <out_width> <out_height> [workers]"))
    (System/exit 1))
  (let [input-path ^String (nth args 0)
        output-path ^String (nth args 1)
        out-w (Integer/parseInt (nth args 2))
        out-h (Integer/parseInt (nth args 3))
        workers (if (>= (count args) 5)
                  (Math/max (int 1) (Integer/parseInt (nth args 4)))
                  1)
        ^bytes raw (Files/readAllBytes (.toPath (File. input-path)))
        result (process-image raw out-w out-h workers)]
    (Files/write (.toPath (File. output-path)) ^bytes (:bytes result) (make-array OpenOption 0))
    (println (str "dimensions " (:width result) "x" (:height result)
                  " min " (:min result)
                  " max " (:max result)
                  " mean " (String/format Locale/US "%.4f" (object-array [(Double/valueOf (double (:mean result)))]))
                  " sum " (:sum result)))
    (flush)))
