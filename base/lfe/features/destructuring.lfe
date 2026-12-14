(defmodule destructuring
  (export (demo 0)))

(defrecord point x y)

(defun demo ()
  (let (((match-point x x y y) (make-point x 3 y 4))
        ((tuple name score) (tuple "Ada" 42)))
    (tuple x y name score)))
