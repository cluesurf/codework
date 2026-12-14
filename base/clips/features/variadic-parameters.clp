; A trailing $? parameter packs any number of arguments into a multifield.
(deffunction sum-all ($?values)
  (bind ?total 0)
  (progn$ (?v ?values)
    (bind ?total (+ ?total ?v)))
  ?total)

(printout t (sum-all 1 2 3 4) crlf)
(printout t (sum-all) crlf)
