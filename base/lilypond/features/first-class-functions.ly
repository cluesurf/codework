\version "2.24.0"

#(define add-one (lambda (x) (+ x 1)))
#(define square (lambda (x) (* x x)))
#(define ops (list add-one square))

#(let ((val 3))
  (for-each (lambda (fn) (set! val (fn val))) ops)
  (ly:message "result=~a" val))
