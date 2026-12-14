(import (scheme base)
        (scheme write))

(define-syntax swap!
  (syntax-rules ()
    ((swap! left right)
     (let ((temp left))
       (set! left right)
       (set! right temp)))))

(let ((temp 1)
      (other 2))
  (swap! temp other)
  (display (list temp other))
  (newline))
