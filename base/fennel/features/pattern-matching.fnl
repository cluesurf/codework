(fn classify-score [score]
  (match score
    100 "perfect"
    (where value (<= 80 value 99)) "strong"
    (where value (<= 60 value 79)) "passing"
    _ "retry"))

(print (classify-score 100))
(print (classify-score 88))
(print (classify-score 65))
(print (classify-score 42))
