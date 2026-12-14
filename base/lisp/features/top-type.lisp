(defun describe-any (value)
  (declare (type t value))
  (typecase value
    (integer "integer")
    (string "string")
    (boolean "boolean")
    (t "other")))

(list (describe-any 42) (describe-any "ok") (describe-any t))
