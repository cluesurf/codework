; Definitions, conditionals, and calls share uniform parenthesized S-expression syntax.
(deffunction factorial (?n)
  (if (<= ?n 1)
    then 1
    else (* ?n (factorial (- ?n 1)))))

(printout t (factorial 5) crlf)
(printout t (factorial 0) crlf)
