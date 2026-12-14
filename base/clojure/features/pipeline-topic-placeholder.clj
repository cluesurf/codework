(defn subtract [left right]
  (- left right))

(defn remaining-from [value]
  (as-> value $
    (subtract 100 $)))

(println (remaining-from 10)) ; => 90
(println (remaining-from 35)) ; => 65
