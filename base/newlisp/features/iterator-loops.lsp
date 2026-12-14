(set 'words '("ant" "bear" "cat"))
(set 'total 0)

(dolist (word words)
  (inc total (length word)))

(println total)
