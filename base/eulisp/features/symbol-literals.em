(defmodule symbol-literals
  (syntax (syntax-0)
   import (level-0))

  (deflocal left 'ready)
  (deflocal right 'ready)
  (deflocal other 'paused)

  (print (eq left right))
  (print (eq left other)))
