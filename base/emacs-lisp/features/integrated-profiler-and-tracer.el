;;; -*- lexical-binding: t; -*-
(require 'profiler)

(defun fib (n)
  (if (< n 2)
      n
    (+ (fib (- n 1)) (fib (- n 2)))))

(profiler-start 'cpu)
(let* ((result (fib 30))
       (profile (profiler-cpu-profile)))
  (profiler-stop)
  (princ (format "fib(30)=%d stacks=%d\n"
                 result
                 (if profile
                     (hash-table-count (profiler-profile-log profile))
                   0))))
