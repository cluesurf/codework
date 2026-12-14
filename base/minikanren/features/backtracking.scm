(define (coloro c)
  (conde
    ((== c 'red))
    ((== c 'green))
    ((== c 'blue))))

(define (allowedo c)
  (== c 'blue))

; Tries red and green, unwinds bindings on failure, succeeds with blue
(run* (c)
  (coloro c)
  (allowedo c))
; => (blue)
