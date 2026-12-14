(defun dynamic-sequence ()
  (let ((slot 10)
        (results nil))
    (push (+ slot 5) results)
    (setf slot "ten")
    (push (length slot) results)
    (nreverse results)))

(format t "~A~%" (dynamic-sequence))
