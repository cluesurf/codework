(load-file (.getPath (java.io.File. (.getParentFile (.getCanonicalFile (java.io.File. ^String *file*))) "code.clj")))

(println (greet))
