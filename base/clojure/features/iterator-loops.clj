(defn total-chars [words]
  (reduce + 0 (for [word words]
                (count word))))

(println (total-chars ["ant" "bear" "cat"])) ; => 10
(println (total-chars []))                   ; => 0
