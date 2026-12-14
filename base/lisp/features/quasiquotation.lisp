(let* ((scale 3)
       (form `(* ,scale x)))
  (list form
        (eval `(let ((x 5)) ,form))))
