; if-then-else evaluates only the selected branch and yields its value directly.
(deffunction classify (?temp)
  (bind ?tier
    (if (>= ?temp 30)
      then "hot"
      else (if (>= ?temp 15)
        then "mild"
        else "cold")))
  ?tier)

(printout t (classify 32) crlf)
(printout t (classify 20) crlf)
(printout t (classify 5) crlf)
