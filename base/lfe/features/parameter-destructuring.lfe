(defmodule parameter-destructuring
  (export (manhattan 1) (demo 0)))

(defun manhattan
  (((map 'x x 'y y))
   (+ (abs x) (abs y))))

(defun demo ()
  (tuple (manhattan (map 'x -3 'y 4))
         (manhattan (map 'x 0 'y 5))))
