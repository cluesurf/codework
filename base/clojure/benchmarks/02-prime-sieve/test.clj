(load-file (.getPath (java.io.File. (.getParentFile (.getCanonicalFile (java.io.File. ^String *file*))) "code.clj")))

(let [args (vec *command-line-args*)
      limit (if (>= (count args) 1)
              (Integer/parseInt (nth args 0))
              1000000)
      [cnt last-prime total] (sieve-primes limit)]
  (println (str cnt " " last-prime " " total)))
