(load-file (.getPath (java.io.File. (.getParentFile (.getCanonicalFile (java.io.File. ^String *file*))) "code.clj")))

(let [args (vec *command-line-args*)
      requested-depth (if (>= (count args) 1)
                        (Integer/parseInt (nth args 0))
                        14)
      result (run-binary-trees requested-depth)
      sb (StringBuilder.)]
  (.append sb (str "stretch tree of depth " (:stretch-depth result) "\t check: " (:stretch-check result) "\n"))
  (doseq [{:keys [iterations depth check]} (:depths result)]
    (.append sb (str iterations "\t trees of depth " depth "\t check: " check "\n")))
  (.append sb (str "long lived tree of depth " (:max-depth result) "\t check: " (:long-lived-check result)))
  (println (.toString sb)))
