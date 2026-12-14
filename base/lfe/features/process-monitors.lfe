(defmodule process-monitors
  (export (observe-worker-exit 0)))

(defun observe-worker-exit ()
  (let* ((worker (spawn (lambda ()
                          (receive ('go (exit "done"))))))
         (ref (monitor 'process worker)))
    (! worker 'go)
    (receive
      ((tuple 'DOWN r 'process pid reason)
       (when (=:= r ref) (=:= pid worker))
       reason))))
