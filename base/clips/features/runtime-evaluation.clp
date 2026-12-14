; eval parses and evaluates a dynamically constructed CLIPS expression string.
(deffunction evaluate-expr (?source)
  (eval ?source))

(bind ?expr (str-cat "(* " 6 " " 7 ")"))
(printout t (evaluate-expr ?expr) crlf)
(printout t (evaluate-expr "(+ 10 (* 5 2))") crlf)
