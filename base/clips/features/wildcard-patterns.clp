; Single-field ? wildcards match and discard positions without binding variables.
(defrule extract-middle
  (triple ? ?y ?)
  =>
  (printout t ?y crlf))

(deffacts sample-triples
  (triple 1 42 9)
  (triple "a" "b" "c"))

(reset)
(run)
