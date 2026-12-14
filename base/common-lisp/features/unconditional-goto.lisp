(defun process (ok1 ok2)
  (let ((status "ok"))
    (tagbody
       (unless ok1
         (setf status "err1")
         (go cleanup))
       (unless ok2
         (setf status "err2")
         (go cleanup))
     cleanup
       (setf status (concatenate 'string status "+cleaned")))
    status))

(format t "~S~%" (process t t))
(format t "~S~%" (process nil t))
