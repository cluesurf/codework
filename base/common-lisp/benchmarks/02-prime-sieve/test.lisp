(load (merge-pathnames "code.lisp" *load-truename*))

(defun parse-limit (args)
  (if (and args (car args))
      (parse-integer (car args))
      1000000))

(multiple-value-bind (count last-prime sum)
    (sieve-primes (parse-limit (cdr sb-ext:*posix-argv*)))
  (format t "~D ~D ~D~%" count last-prime sum))
(finish-output)
