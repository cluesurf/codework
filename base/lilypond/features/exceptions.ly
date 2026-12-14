\version "2.24.0"

#(define (parse-positive text)
  (let ((n (string->number text)))
    (if (and n (> n 0)) n (throw 'invalid-positive text))))

#(define (safe-parse text)
  (catch 'invalid-positive
    (lambda () (parse-positive text))
    (lambda (key . args) 0)))

#(ly:message "neg=~a pos=~a" (safe-parse "-4") (safe-parse "12"))
