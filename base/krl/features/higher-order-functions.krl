(DEFINEQ
  (applyTwice (fn value)
    (APPLY* fn (APPLY* fn value))))

(applyTwice (FUNCTION (LAMBDA (x) (IPLUS x 3))) 4) ; => 10
