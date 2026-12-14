(defmodule keyword-values
  (syntax (syntax-0)
   import (level-0))

  (deflocal config (make <table>))
  (setter table-ref config host: "localhost")
  (setter table-ref config port: 8080)

  (print (table-ref config port:)))
