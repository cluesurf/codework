(let* ((expr '(+ 2 3))
       (op (first expr))
       (transformed (cons '* (rest expr))))
  (list op transformed (eval transformed)))
