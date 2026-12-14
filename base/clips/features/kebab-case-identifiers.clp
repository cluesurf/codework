; Hyphens inside symbols and variable names stay part of the identifier.
(deffunction compute-net-total (?gross-amount ?discount-amount)
  (- ?gross-amount ?discount-amount))

(printout t (compute-net-total 100 15) crlf)
(printout t (compute-net-total 40 0) crlf)
