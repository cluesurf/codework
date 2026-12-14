; Pattern guards attach boolean test predicates to structural rule matches.
(defrule pair-equal
  (pair ?x ?y)
  (test (= ?x ?y))
  =>
  (printout t ?x " " ?y " -> equal" crlf))

(defrule pair-greater
  (pair ?x ?y)
  (test (> ?x ?y))
  =>
  (printout t ?x " " ?y " -> greater" crlf))

(defrule pair-less
  (pair ?x ?y)
  (test (< ?x ?y))
  =>
  (printout t ?x " " ?y " -> less" crlf))

(deffacts sample-pairs
  (pair 3 3) (pair 5 2) (pair 1 4))

(reset)
(run)
