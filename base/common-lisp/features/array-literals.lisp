(defun inspect-primes ()
  (let ((primes #(2 3 5 7 11)))
    (list (length primes)
          (aref primes 0)
          (aref primes (1- (length primes))))))

(format t "~A~%" (inspect-primes))
