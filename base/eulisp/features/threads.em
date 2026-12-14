(defmodule threads-demo
  (syntax (syntax-0)
   import (level-0 thread))

  (defun sum-list (xs)
    (accumulate + 0 xs))

  (deflocal left (make <thread> function: (lambda () (sum-list '(1 2 3)))))
  (deflocal right (make <thread> function: (lambda () (sum-list '(4 5 6)))))
  (thread-start left)
  (thread-start right)

  (print (+ (thread-value left) (thread-value right))))
