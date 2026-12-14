(import (scheme base)
        (scheme write))

(define (record-sign n log)
  (define (append-entry entry)
    (vector-set! log 0 (append (vector-ref log 0) (list entry))))
  (cond
    ((> n 0) (append-entry "pos"))
    ((= n 0) (append-entry "zero"))
    (else (append-entry "neg"))))

(for-each
 (lambda (number)
   (let ((log (vector '())))
     (record-sign number log)
     (display (vector-ref log 0))
     (newline)))
 '(4 0 -9))
