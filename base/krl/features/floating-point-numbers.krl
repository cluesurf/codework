(DEFINEQ
  (circleArea (radius)
    (FTIMES 3.141592653589793 (FTIMES radius radius))))

(SETQ area (circleArea 2.5))
(SETQ infVal (FQUOTIENT 1.0 0.0))
(SETQ nanVal (FQUOTIENT 0.0 0.0))
(LIST area infVal (NOT (FEQP nanVal nanVal))) ; => (19.634954084936208 Infinity T)
