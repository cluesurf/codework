;; QUOTE suppresses evaluation and preserves the syntax tree as data.
(let ((form (quote (+ 1 2))))
  (format t "form:   ~A~%" form)
  (format t "length: ~A~%" (length form))
  (format t "head:   ~A (symbolp=~A)~%" (first form) (symbolp (first form)))
  (format t "number: ~A~%" (numberp form)))
