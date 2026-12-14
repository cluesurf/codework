(fn total-chars [words]
  (var total 0)
  (each [_ word (ipairs words)]
    (set total (+ total (length word))))
  total)

(print (total-chars ["ant" "bear" "cat"]))
(print (total-chars []))
