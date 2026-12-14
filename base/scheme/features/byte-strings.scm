(import (scheme base)
        (scheme write))

(define magic #u8(80 78 71 #x0A))

(define (bytevector->list bytes)
  (let loop ((index 0) (result '()))
    (if (= index (bytevector-length bytes))
        (reverse result)
        (loop (+ index 1) (cons (bytevector-u8-ref bytes index) result)))))

(display (bytevector-length magic))
(newline)
(display (bytevector->list magic))
(newline)
