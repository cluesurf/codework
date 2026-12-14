(defmodule string-literals
  (syntax (syntax-0)
   import (level-0))

  (deflocal greeting "Hello, \"world\"\n")
  (deflocal count (size greeting))
  (deflocal ends-with-lf (eq (element greeting (- count 1)) #\newline))

  (print count)
  (print ends-with-lf))
