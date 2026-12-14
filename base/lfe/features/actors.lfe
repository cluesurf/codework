(defmodule actors
  (export (start 0) (increment 1) (get-count 1) (demo 0)))

(defun start ()
  (spawn (lambda () (loop 0))))

(defun loop (count)
  (receive
    ('increment
     (loop (+ count 1)))
    ((tuple 'get-count from)
     (! from (tuple 'count count))
     (loop count))))

(defun increment (pid)
  (! pid 'increment)
  'ok)

(defun get-count (pid)
  (! pid (tuple 'get-count (self)))
  (receive ((tuple 'count value) value)))

(defun demo ()
  (let ((counter (start)))
    (increment counter)
    (increment counter)
    (get-count counter)))
