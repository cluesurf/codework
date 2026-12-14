(defmodule method-resolution-order
  (syntax (syntax-0)
   import (level-0 mop-inspect))

  (defclass <base> () ())
  (defclass <left> (<base>) ())
  (defclass <right> (<base>) ())
  (defclass <child> (<left> <right>) ())

  (defgeneric origin (x))
  (defmethod origin ((x <base>)) "base")
  (defmethod origin ((x <right>)) "right")
  (defmethod origin ((x <left>)) (call-next-method))

  (print (class-precedence-list <child>))
  (print (origin (make <child>))))
