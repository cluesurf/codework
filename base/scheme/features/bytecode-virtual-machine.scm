; Compile to portable Guile VM bytecode (.go):
;   guild compile -o hello.go bytecode-virtual-machine.scm
; Execute on the Guile bytecode virtual machine:
;   guile -l bytecode-virtual-machine.scm
(import (scheme base)
        (scheme write))

(define (hello)
  (display "Hello, Ada!")
  (newline))

(hello)
