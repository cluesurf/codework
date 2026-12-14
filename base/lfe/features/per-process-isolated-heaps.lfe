(defmodule per-process-isolated-heaps
  (export (demo 0)))

(defun worker-b-loop ()
  (receive
    ((tuple 'store items)
     (receive
       ((tuple 'inspect parent)
        (! parent (tuple 'b-copy items)))))))

(defun demo ()
  (let* ((parent (self))
         (worker-b (spawn (lambda () (worker-b-loop))))
         (_worker-a (spawn (lambda ()
                             (let ((items (list 1 2 3)))
                               (! worker-b (tuple 'store items)))
                             ;; Drop local data and collect worker-a's heap alone.
                             (erlang:garbage_collect (self))
                             (! parent 'worker-a-done)))))
    (receive ('worker-a-done 'ok))
    (! worker-b (tuple 'inspect parent))
    (receive ((tuple 'b-copy copy) copy))))
