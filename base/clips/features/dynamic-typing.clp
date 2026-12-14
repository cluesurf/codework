; Runtime values carry type tags, allowing one variable to hold different types in sequence.
(deffunction dynamic-sequence ()
  (bind ?slot 10)
  (bind ?sum (+ ?slot 5))
  (bind ?slot "ten")
  (bind ?len (str-length ?slot))
  (create$ ?sum ?len))

(printout t (dynamic-sequence) crlf)
