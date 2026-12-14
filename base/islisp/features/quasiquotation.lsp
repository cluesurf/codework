(defmacro with-scaled-x (scale-val x-val)
  `((lambda (x) (* ,scale-val x)) ,x-val))

(let* ((scale 3)
       (template `(* ,scale x)))
  (format (standard-output) "tree=~S eval=~D~%"
          template
          (with-scaled-x 3 5)))
