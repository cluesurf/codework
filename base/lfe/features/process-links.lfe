(defmodule process-links
  (export (trap-linked-crash 0)))

(defun trap-linked-crash ()
  (process_flag 'trap_exit 'true)
  (let ((child (spawn_link (lambda () (exit "boom")))))
    (receive
      ((tuple 'EXIT pid reason) (when (=:= pid child))
       reason))))
