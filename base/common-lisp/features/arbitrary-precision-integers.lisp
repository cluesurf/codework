(defun factorial (n)
  (let ((acc 1))
    (loop for i from 2 to n do (setf acc (* acc i)))
    acc))

(format t "2^100: ~D~%" (expt 2 100))
(format t "30!:   ~D~%" (factorial 30))
