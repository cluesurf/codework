(* FUNARG explicitly captures BASE lexically across dynamic callers *)
(DEFINEQ
  (MAKE-ADD-BASE (LAMBDA (BASE)
    (FUNCTION (LAMBDA (X) (IPLUS X BASE)) (BASE))))
  (CALLER (LAMBDA (ADD-BASE)
    (PROG ((BASE 100))
      (RETURN (APPLY* ADD-BASE 5))))))

(PROG ((ADD-BASE (MAKE-ADD-BASE 10)))
  (PRINT (CALLER ADD-BASE)))
