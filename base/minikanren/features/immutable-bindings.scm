; Logic variables in a miniKanren substitution cannot be reassigned
(define port 8080)
(define next-port (+ port 1))

; Re-unifying a bound logic variable with 9090 fails cleanly -> ()
(run* (p)
  (== p port)
  (== p 9090))
; => ()
