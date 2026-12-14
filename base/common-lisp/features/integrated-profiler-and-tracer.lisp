;; SBCL ships the sb-sprof statistical profiler; ANSI TIME reports runtime
;; and allocation counts across every Common Lisp implementation.
#+sbcl (require :sb-sprof)

(defun fib (n)
  (if (< n 2)
      n
      (+ (fib (- n 1)) (fib (- n 2)))))

(compile 'fib)

#+sbcl
(sb-sprof:with-profiling (:report :flat :loop nil)
  (format t "fib(30)=~A~%" (fib 30)))

#-sbcl
(time (format t "fib(30)=~A~%" (fib 30)))
