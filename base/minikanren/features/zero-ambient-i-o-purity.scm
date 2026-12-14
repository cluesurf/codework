; Pure miniKanren relations operate solely on substitutions
(define (normalize-name-o raw out)
  (conde
    ((== raw " Ada ") (== out "Ada"))
    ((== raw "Ada") (== out "Ada"))))

; No clock, filesystem, or environment primitives exist in the core DSL
(run* (q)
  (normalize-name-o " Ada " q))
; => ("Ada")
