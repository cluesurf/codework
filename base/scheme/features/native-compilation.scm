; Compile to a standalone native executable with Chicken or Gambit:
;   csc -O3 native-compilation.scm -o hello && ./hello
(import (scheme base)
        (scheme write))

(define (main)
  (display "Hello, Ada!")
  (newline))

(main)
