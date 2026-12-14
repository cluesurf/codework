(define (membero x lst)
  (fresh (a d)
    (== (cons a d) lst)
    (conde
      ((== a x))
      ((membero x d)))))

; Failure of the even check drives membero forward until 8 succeeds
(run 1 (x)
  (membero x '(3 5 8 9))
  (project (x)
    (if (= 0 (modulo x 2)) (== #t #t) (== #t #f))))
; => (8)
