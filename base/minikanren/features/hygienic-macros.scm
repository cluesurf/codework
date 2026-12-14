; syntax-rules keeps macro-internal temp isolated from caller's temp
(define-syntax swap!
  (syntax-rules ()
    ((_ a b)
     (let ((temp a))
       (set! a b)
       (set! b temp)))))

(let ((temp 1) (other 2))
  (swap! temp other)
  (run* (q) (== q (list temp other))))
; => ((2 1))
