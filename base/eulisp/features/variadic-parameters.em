(defmodule variadic-parameters
  (syntax (syntax-0)
   import (level-0)
   export (sum-all))

  (defun sum-all values
    (accumulate + 0 values))

  (print (sum-all 1 2 3 4)))
