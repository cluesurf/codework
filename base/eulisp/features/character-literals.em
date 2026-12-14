(defmodule character-literals
  (syntax (syntax-0)
   import (level-0))

  (deflocal letter #\A)
  (deflocal omega #\Ω)
  (deflocal letter-code (convert letter <integer>))
  (deflocal omega-code (convert omega <integer>))

  (print (list letter-code omega-code)))
