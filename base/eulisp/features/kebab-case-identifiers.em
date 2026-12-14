(defmodule kebab-case
  (syntax (syntax-0)
   import (level-0)
   export (compute-net-total))

  (defun compute-net-total (gross-amount discount-amount)
    (- gross-amount discount-amount))

  (print (compute-net-total 120 25)))
