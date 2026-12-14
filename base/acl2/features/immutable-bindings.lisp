(in-package "ACL2")

;; ACL2 is purely applicative: there is no assignment form (setq/setf)
;; to mutate an existing lexical binding or defconst.
(defconst *port* 8080)

(defun next-port ()
  (let* ((port *port*)
         (next-port (+ port 1)))
    next-port))

(defthm next-port-is-8081
  (equal (next-port) 8081))
