; progn$ iterates over every element of a multifield without manual index arithmetic.
(deffunction total-chars (?words)
  (bind ?total 0)
  (progn$ (?word ?words)
    (bind ?total (+ ?total (str-length ?word))))
  ?total)

(printout t (total-chars (create$ "ant" "bear" "cat")) crlf)
(printout t (total-chars (create$)) crlf)
