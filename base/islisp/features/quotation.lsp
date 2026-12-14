(let ((form '(+ 1 2)))
  (format (standard-output) "len=~D head=~A form=~S~%"
          (length form) (car form) form))
