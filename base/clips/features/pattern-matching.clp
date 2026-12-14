; Rule patterns match facts structurally using literal and range constraints.
(defrule score-perfect
  (score 100)
  =>
  (printout t "100 -> perfect" crlf))

(defrule score-strong
  (score ?s&:(>= ?s 80)&:(<= ?s 99))
  =>
  (printout t ?s " -> strong" crlf))

(defrule score-passing
  (score ?s&:(>= ?s 60)&:(<= ?s 79))
  =>
  (printout t ?s " -> passing" crlf))

(defrule score-retry
  (score ?s&:(< ?s 60))
  =>
  (printout t ?s " -> retry" crlf))

(deffacts sample-scores
  (score 100) (score 88) (score 65) (score 42))

(reset)
(run)
