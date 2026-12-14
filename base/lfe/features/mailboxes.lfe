(defmodule mailboxes
  (export (drain-mailbox 0)))

(defun worker-drain (parent)
  (let* ((v1 (receive ((tuple _ v) v)))
         (v2 (receive ((tuple _ v) v)))
         (v3 (receive ((tuple _ v) v))))
    (! parent (tuple 'drained (list v1 v2 v3)))))

(defun drain-mailbox ()
  (let* ((parent (self))
         (worker (spawn (lambda () (worker-drain parent)))))
    (! worker (tuple "first" 1))
    (! worker (tuple "second" 2))
    (! worker (tuple "third" 3))
    (receive ((tuple 'drained items) items))))
