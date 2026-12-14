; Doubles an integer or floating-point input value.
(deffunction double-value (?n)
  (* ?n 2)) ; multiply the input by 2

(printout t (double-value 6) crlf)
(printout t (double-value -3) crlf)
