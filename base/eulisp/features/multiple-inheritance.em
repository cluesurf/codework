(defmodule multiple-inheritance
  (syntax (syntax-0)
   import (level-0))

  (defclass <printable> () ())
  (defclass <serializable> () ())
  (defclass <document> (<printable> <serializable>) ())

  (defgeneric print-label (item))
  (defmethod print-label ((item <printable>)) "label")

  (defgeneric to-bytes (item))
  (defmethod to-bytes ((item <serializable>)) #(1 2))

  (deflocal doc (make <document>))
  (print (list (print-label doc) (to-bytes doc))))
