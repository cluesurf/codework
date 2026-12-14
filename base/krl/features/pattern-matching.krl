(DEFINEQ
  (classifyScore (score)
    (MATCH score
      (100 "perfect")
      ((a Integer (WHICH (AND (IGEQ SELF 80) (ILEQ SELF 99)))) "strong")
      ((a Integer (WHICH (AND (IGEQ SELF 60) (ILEQ SELF 79)))) "passing")
      ((a Integer) "retry"))))

(MAPCAR (QUOTE (100 88 65 42)) (FUNCTION classifyScore))
; => ("perfect" "strong" "passing" "retry")
