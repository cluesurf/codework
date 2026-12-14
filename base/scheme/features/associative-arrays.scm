(import (scheme base)
        (scheme write)
        (srfi 69))

(define scores (make-hash-table string=?))

(hash-table-set! scores "ada" 95)
(hash-table-set! scores "lin" 88)
(hash-table-set! scores "sam" 91)
(hash-table-set! scores "lin" 92)

(display (hash-table-ref scores "lin"))
(newline)
(display (hash-table-ref scores "ada"))
(newline)
