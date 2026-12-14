(defmodule compile-time-execution
  (export (fact-6 0)))

(eval-when-compile
  (defun ct-factorial
    ((0) 1)
    ((n) (* n (ct-factorial (- n 1))))))

(defmacro compile-time-factorial (n)
  (ct-factorial n))

(defun fact-6 ()
  ;; Expands to the constant integer 720 during compilation.
  (compile-time-factorial 6))
