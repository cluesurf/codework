; Operator-before-operand prefix evaluation removes precedence ambiguity
(DEFINEQ
  (computeScaled (a b c)
    (ITIMES (IPLUS a b) c)))

(computeScaled 3 4 5) ; => 35
