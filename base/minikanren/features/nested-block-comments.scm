; R6RS/R7RS nested block comments track delimiter depth cleanly
(define (active-value)
  #| Outer disabled block
     #| Inner disabled expression: (+ 1 2) |#
     still commented out |#
  42)

(run* (q) (== q (active-value)))
; => (42)
