(define (display-name nickname)
  (if (nil? nickname)
      "guest"
      nickname))

(set 'nickname nil)
(println (display-name nickname))
(println (display-name ""))
