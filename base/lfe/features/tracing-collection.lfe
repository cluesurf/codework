(defmodule tracing-collection
  (export (demo 0)))

(defun build-orphans ()
  (let* ((orphan-a (tuple 'node "orphanA" (lists:seq 1 1000)))
         (_orphan-b (tuple 'node "orphanB" orphan-a)))
    'ok))

(defun demo ()
  (let ((head (map 'value "head"
                   'next (map 'value "middle"
                              'next (map 'value "tail"
                                         'next 'none)))))
    (build-orphans)
    (erlang:garbage_collect (self))
    (let (((map 'next (map 'next (map 'value tail-value))) head))
      tail-value)))
