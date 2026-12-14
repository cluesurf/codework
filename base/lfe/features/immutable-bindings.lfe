(defmodule immutable-bindings
  (export (demo 0)))

(defun demo ()
  ;; LFE bindings are immutable and have no variable reassignment operator.
  (let* ((port 8080)
         (next-port (+ port 1))
         (rebind-attempt
           (try
             (case 9090
               (value (when (=:= value port)) value)
               (other (erlang:error (tuple 'badmatch other))))
             (catch
               ((tuple 'error (tuple 'badmatch val) _)
                (tuple 'rejected val))))))
    (tuple port next-port rebind-attempt)))
