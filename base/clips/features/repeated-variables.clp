; Repeating ?x in a pattern unifies both slots and matches only equal pairs.
(defrule same-pair-match
  (pair ?x ?x)
  =>
  (printout t "(" ?x " " ?x ") -> TRUE" crlf))

(defrule same-pair-mismatch
  (pair ?x ?y&~?x)
  =>
  (printout t "(" ?x " " ?y ") -> FALSE" crlf))

(deffacts sample-pairs
  (pair 7 7)
  (pair 7 8))

(reset)
(run)
