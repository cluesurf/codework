(defn classify-score [score]
  (match score
    100 "perfect"
    value :if (<= 80 value 99) "strong"
    value :if (<= 60 value 79) "passing"
    _ "retry"))

(print (classify-score 100)) ; => perfect
(print (classify-score 88))  ; => strong
(print (classify-score 65))  ; => passing
(print (classify-score 42))  ; => retry
