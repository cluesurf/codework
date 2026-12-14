(define (parse-positive text)
  (let (n (int text))
    (if (<= n 0)
        (throw-error "non-positive input")
        n)))

(define (safe-parse text)
  (let (result nil)
    (if (catch (parse-positive text) 'result)
        result
        0)))

(println (safe-parse "-4"))
(println (safe-parse "12"))
