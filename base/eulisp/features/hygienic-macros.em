(defmodule swap-syntax
  (syntax (syntax-0)
   import (level-0)
   export (swap))

  (defsyntax swap (a b)
    (let ((temp (gensym)))
      `(let ((,temp ,a))
         (setq ,a ,b)
         (setq ,b ,temp)))))

(defmodule main
  (syntax (syntax-0 swap-syntax)
   import (level-0))

  (deflocal temp 1)
  (deflocal other 2)
  (swap temp other)
  (print (list temp other)))
