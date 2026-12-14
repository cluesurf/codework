(defun direction-p (value)
  (and (stringp value)
       (not (null (member value '("north" "south" "east" "west") :test #'string=)))))

(deftype direction () '(satisfies direction-p))

(defun move-step (direction)
  (check-type direction direction)
  (cond
    ((string= direction "north") '(0 1))
    ((string= direction "south") '(0 -1))
    ((string= direction "east")  '(1 0))
    ((string= direction "west")  '(-1 0))))

(format t "~A~%" (move-step "north"))
(handler-case (move-step "up")
  (type-error (err) (format t "rejected: ~A~%" (type-of err))))
