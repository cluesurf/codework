(defmodule location-transparent-messaging
  (export (echo-loop 0) (send-ping 2) (demo-local 0) (demo-remote 1)))

(defun echo-loop ()
  (receive
    ((tuple 'ping reply-to)
     (! reply-to "pong")
     (echo-loop))))

(defun send-ping (target-pid reply-to)
  ;; Identical send syntax works for both local PIDs and remote node PIDs.
  (! target-pid (tuple 'ping reply-to))
  (receive (reply reply)))

(defun demo-local ()
  (let ((local-pid (spawn (lambda () (echo-loop)))))
    (send-ping local-pid (self))))

(defun demo-remote (remote-node)
  (let ((remote-pid (spawn remote-node 'location-transparent-messaging 'echo-loop '())))
    (send-ping remote-pid (self))))
