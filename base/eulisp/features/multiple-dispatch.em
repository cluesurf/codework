(defmodule multiple-dispatch
  (syntax (syntax-0)
   import (level-0)
   export (collide))

  (defclass <asteroid> () ())
  (defclass <ship> () ())

  (defgeneric collide (a b))
  (defmethod collide ((a <asteroid>) (b <ship>)) "asteroid hits ship")
  (defmethod collide ((a <ship>) (b <asteroid>)) "ship evades asteroid")
  (defmethod collide ((a <asteroid>) (b <asteroid>)) "asteroids shatter")
  (defmethod collide ((a <ship>) (b <ship>)) "ships dock")

  (print (collide (make <asteroid>) (make <ship>))))
