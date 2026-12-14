(setq scale 2)

(defun scaled (value)
  (* value scale)
)

(defun with-scale-ten (value / scale)
  (setq scale 10)
  (scaled value)
)

(princ (list (scaled 4) (with-scale-ten 4))) ; (8 40)
