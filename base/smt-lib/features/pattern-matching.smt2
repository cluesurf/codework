(set-logic ALL)
(declare-datatype Band ((Perfect) (Strong) (Passing) (Retry)))
(define-fun toBand ((score Int)) Band
  (ite (= score 100) Perfect
    (ite (>= score 80) Strong
      (ite (>= score 60) Passing Retry))))
(define-fun classifyScore ((score Int)) String
  (match (toBand score) (
    (Perfect "perfect")
    (Strong "strong")
    (Passing "passing")
    (Retry "retry"))))
(assert (and (= (classifyScore 100) "perfect") (= (classifyScore 88) "strong")
             (= (classifyScore 65) "passing") (= (classifyScore 42) "retry")))
(check-sat)
