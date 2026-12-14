(defmodule metaclasses
  (syntax (syntax-0)
   import (level-0 mop-class))

  (deflocal registry '())

  (defclass <registry-meta> (<class>) ())

  (defmethod initialize ((cls <registry-meta>) initargs)
    (call-next-method)
    (setq registry (append registry (list (class-name cls))))
    cls)

  (defclass <plugin-a> () () metaclass: <registry-meta>)
  (defclass <plugin-b> () () metaclass: <registry-meta>)

  (print registry))
