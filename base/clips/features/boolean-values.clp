; CLIPS represents booleans with the symbols TRUE and FALSE and prefix logic operators.
(deffunction check-booleans ()
  (bind ?is-ready TRUE)
  (bind ?has-error FALSE)
  (printout t (and ?is-ready (not ?has-error)) crlf)
  (printout t (or ?has-error (> 3 5)) crlf)
  (printout t (eq ?is-ready TRUE) crlf)
  (printout t (eq 1 TRUE) crlf))

(check-booleans)
