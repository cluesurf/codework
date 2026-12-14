;; NIL represents absence and stays distinct from empty strings and zero.
(defun display-name (nickname)
  (if (null nickname)
      "guest"
      nickname))

(let ((nickname nil))
  (format t "~S~%" (display-name nickname))
  (format t "~S~%" (display-name "Ada"))
  (format t "~S~%" (display-name "")))
