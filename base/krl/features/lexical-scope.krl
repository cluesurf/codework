; Explicit FUNARG closure captures surrounding lexical base = 10
(SETQ base 10)
(SETQ addBase
  (FUNCTION (LAMBDA (x) (IPLUS x base)) (base)))

(DEFINEQ
  (caller ()
    (PROG ((base 100))
      (RETURN (APPLY* addBase 5)))))

(caller) ; => 15
