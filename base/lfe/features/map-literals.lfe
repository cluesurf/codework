(defmodule map-literals
  (export (lookup-port 1) (demo 0)))

(defun lookup-port (name)
  (let ((ports #m("http" 80 "https" 443 "ssh" 22)))
    (maps:get name ports)))

(defun demo ()
  (tuple (lookup-port "https")
         (lookup-port "ssh")))
