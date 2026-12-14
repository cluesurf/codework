(defn total-chars [words]
  (var total 0)
  (each word words
    (+= total (length word)))
  total)

(print (total-chars ["ant" "bear" "cat"])) # 10
(print (total-chars []))                   # 0
