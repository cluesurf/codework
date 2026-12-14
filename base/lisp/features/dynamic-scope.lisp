(defvar *scale* 2)

(defun scaled (value)
  (* value *scale*))

(defun with-scale-ten (value)
  (let ((*scale* 10))
    (scaled value)))

(list (with-scale-ten 4) (scaled 4))
