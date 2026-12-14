(defn total-chars [words]
  (setv total 0)
  (for [word words]
    (+= total (len word)))
  total)

(print (total-chars ["ant" "bear" "cat"])) ; => 10
(print (total-chars []))                   ; => 0
