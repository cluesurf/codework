; Arguments pass by value, so rebinding a parameter leaves the caller unchanged.
(deffunction add-ten-locally (?amount)
  (bind ?amount (+ ?amount 10))
  ?amount)

(deffunction verify-call-by-value (?start)
  (bind ?price ?start)
  (bind ?updated (add-ten-locally ?price))
  (printout t "returned=" ?updated " caller=" ?price crlf))

(verify-call-by-value 50)
(verify-call-by-value 0)
