; Substitutions are immutable persistent association lists with no raw pointers
(define (sum-list xs)
  (if (null? xs) 0 (+ (car xs) (sum-list (cdr xs)))))

(define values '(10 20 30))
(define total (sum-list values))
(define extended (append values '(40)))

(run* (q) (== q (list total (sum-list extended))))
; => ((60 100))
