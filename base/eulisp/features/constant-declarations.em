(defmodule constant-declarations
  (syntax (syntax-0)
   import (level-0)
   export (max-retries total-attempts))

  (defconstant max-retries 3)

  (defun total-attempts (extra)
    (+ max-retries extra))

  (print (total-attempts 2)))
