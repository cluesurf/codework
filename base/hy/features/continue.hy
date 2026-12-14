(defn sum-positive [items]
  (setv total 0)
  (for [item items]
    (when (< item 0)
      (continue))
    (+= total item))
  total)

(print (sum-positive [3 -1 4 -2 5])) ; => 12
(print (sum-positive [-5 -1]))       ; => 0
