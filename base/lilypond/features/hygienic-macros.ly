\version "2.24.0"

#(define-syntax swap!
  (syntax-rules ()
    ((swap! a b)
     (let ((temp a))
       (set! a b)
       (set! b temp)))))

#(let ((temp 10) (other 25))
  (swap! temp other)
  (ly:message "temp=~a other=~a" temp other))
