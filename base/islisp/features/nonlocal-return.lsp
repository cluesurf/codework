(defun each (items fn)
  (for ((rest items (cdr rest)))
       ((null rest) nil)
    (funcall fn (car rest))))

(defun find-negative (nums)
  (block exit
    (each nums
          (lambda (x)
            (if (< x 0)
                (return-from exit x))))
    nil))

(format (standard-output) "~D~%" (find-negative '(3 7 -2 9)))
