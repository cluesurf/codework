(defun process (ok1 ok2)
  (let ((events nil))
    (tagbody
      (unless ok1 (go cleanup))
      (push :step1 events)
      (unless ok2 (go cleanup))
      (push :step2 events)
     cleanup
      (push :cleaned events))
    (nreverse events)))

(list (process t nil) (process t t))
