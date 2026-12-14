(defmodule tracing-collection
  (syntax (syntax-0)
   import (level-0))

  (defun make-cycle ()
    (let ((orphan-a (cons 'a ())) (orphan-b (cons 'b ())))
      (setter cdr orphan-a orphan-b)
      (setter cdr orphan-b orphan-a)
      ()))

  (deflocal head (cons 'head (cons 'middle (cons 'tail ()))))
  (make-cycle)
  (gc)
  (print head))
