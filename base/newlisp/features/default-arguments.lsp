(define (greet name (punctuation "!"))
  (string "Hello, " name punctuation))

(println (greet "Ada"))
(println (greet "Ada" "?"))
