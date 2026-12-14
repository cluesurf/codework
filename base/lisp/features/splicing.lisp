(let* ((middle '(2 3 4))
       (flat `(1 ,@middle 5)))
  (list (length flat)
        flat))
