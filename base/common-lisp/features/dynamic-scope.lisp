(defvar *scale* 2)

(defun scaled (value)
  (* value *scale*))

(defun with-scale-ten (value)
  (let ((*scale* 10))
    (scaled value)))

(format t "top level: ~A~%" (scaled 4))
(format t "rebound:   ~A~%" (with-scale-ten 4))
