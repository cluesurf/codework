; Prefix operators precede their arguments inside each parenthesized call.
(deffunction compute-scaled (?a ?b ?c)
  (* (+ ?a ?b) ?c))

(printout t (compute-scaled 3 4 5) crlf)
(printout t (compute-scaled 2 6 3) crlf)
