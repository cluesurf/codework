(defmodule math-internal
  (syntax (syntax-0) import (level-0) export (clamp))
  (defun clamp (x lo hi)
    (cond ((< x lo) lo) ((> x hi) hi) (t x))))

(defmodule prelude
  (syntax (syntax-0)
   import (level-0 math-internal)
   expose (math-internal)))

(defmodule main
  (syntax (syntax-0)
   import (level-0 (only (clamp) prelude)))
  (print (clamp 15 0 10)))
