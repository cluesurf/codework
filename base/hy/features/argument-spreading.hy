(defn sum-three [first second third]
  (+ first second third))

(setv numbers [4 5 6])
(print (sum-three #* numbers))       ; => 15
(print (sum-three #* [10 -3 2]))     ; => 9
