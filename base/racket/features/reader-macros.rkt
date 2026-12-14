#lang racket

(define (read-vector-items port)
  (let loop ([acc '()])
    (define next (peek-char port))
    (cond
      [(eof-object? next) (error 'read-vector-items "unterminated [")]
      [(char-whitespace? next) (read-char port) (loop acc)]
      [(char=? next #\]) (read-char port) (list->vector (reverse acc))]
      [else (loop (cons (read/recursive port) acc))])))

(define read-bracket-vector
  (case-lambda
    [(_ch port) (read-vector-items port)]
    [(_ch port _src _line _col _pos) (read-vector-items port)]))

(define vector-rt
  (make-readtable (current-readtable)
                  #\[ 'terminating-macro read-bracket-vector))

(define vec
  (parameterize ([current-readtable vector-rt])
    (read (open-input-string "[10 20 30]"))))

(displayln vec)
(displayln (vector-ref vec 1))
