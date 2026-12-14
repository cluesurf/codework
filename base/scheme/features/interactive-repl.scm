; Interactive REPL session (chez / chibi-scheme / guile):
; > (define x 21)
; > (* x 2)
; 42
(import (scheme base)
        (scheme eval)
        (scheme repl)
        (scheme write))

(define session (interaction-environment))
(eval '(define x 21) session)
(display (eval '(* x 2) session))
(newline)
