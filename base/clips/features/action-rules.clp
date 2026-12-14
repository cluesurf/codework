; Production rules stay dormant until a matching fact event triggers activation.
(defglobal ?*log* = (create$))

(defrule watch-value
  (bound-value ?x)
  =>
  (bind ?*log* (create$ ?*log* ?x)))

(reset)
(run)
(printout t "before: " ?*log* crlf)
(assert (bound-value 42))
(run)
(printout t "after: " ?*log* crlf)
