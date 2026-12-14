;; Backquote keeps * and X literal while comma evaluates only SCALE.
(let* ((scale 3)
       (expr `(* ,scale x)))
  (format t "form:  ~A~%" expr)
  (format t "scale: ~A~%" (second expr))
  (format t "eval:  ~A~%" (eval `(let ((x 5)) ,expr))))
