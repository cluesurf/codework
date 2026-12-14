(defun display-name (nickname)
  (if (null nickname)
      "guest"
      nickname))

(let ((nickname nil))
  (list (display-name nickname)
        (display-name "")
        (display-name 0)))
