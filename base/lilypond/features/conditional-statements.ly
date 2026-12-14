\version "2.24.0"

#(define log-entries '())
#(define (record-sign n)
  (cond
    ((> n 0) (set! log-entries (append log-entries '("pos"))))
    ((= n 0) (set! log-entries (append log-entries '("zero"))))
    (else    (set! log-entries (append log-entries '("neg"))))))

#(begin (record-sign 4) (record-sign 0) (record-sign -2))
#(ly:message "~a" log-entries)
