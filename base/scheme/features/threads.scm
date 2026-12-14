(import (scheme base)
        (scheme write)
        (srfi 18))

(define (sum-list numbers)
  (let loop ((rest numbers) (total 0))
    (if (null? rest)
        total
        (loop (cdr rest) (+ total (car rest))))))

(define (threaded-sum left right)
  (let* ((results (vector 0 0))
         (first-thread
           (make-thread (lambda () (vector-set! results 0 (sum-list left)))))
         (second-thread
           (make-thread (lambda () (vector-set! results 1 (sum-list right))))))
    (thread-start! first-thread)
    (thread-start! second-thread)
    (thread-join! first-thread)
    (thread-join! second-thread)
    (+ (vector-ref results 0) (vector-ref results 1))))

(display (threaded-sum '(1 2 3) '(4 5 6)))
(newline)
