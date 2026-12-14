; Interactive CLIPS REPL session:
; CLIPS> (defglobal ?*x* = 21)
; CLIPS> (* ?*x* 2)
; 42

(defglobal ?*x* = 21)

(deffunction repl-session ()
  (printout t (eval "(* ?*x* 2)") crlf))

(repl-session)
