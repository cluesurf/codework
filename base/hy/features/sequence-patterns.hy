(defn ends-sum [items]
  (match items
    [first #* middle last] (+ first last)
    [only] only
    [] 0))

(print (ends-sum [10 20 30 5])) ; => 15
(print (ends-sum [9]))          ; => 9
(print (ends-sum []))           ; => 0
