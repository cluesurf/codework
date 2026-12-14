; Guarded error signaling with ERRORSET catches non-positive inputs
(DEFINEQ
  (parsePositive (text)
    (PROG ((n (READSTRING text)))
      (IF (ILEQ n 0) THEN (ERROR "non-positive" text))
      (RETURN n))))

(DEFINEQ
  (safeParse (text)
    (PROG ((res (ERRORSET (LIST 'parsePositive text) NIL)))
      (RETURN (IF res THEN (CAR res) ELSE 0)))))

(LIST (safeParse "-4") (safeParse "12")) ; => (0 12)
