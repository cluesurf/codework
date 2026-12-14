; Verification queries for 3-coloring of the triangular prism graph
(set-option :produce-models true)

; 1. Verify 3-coloring is satisfiable and report colors
(push 1)
(check-sat)
(get-value (c0 c1 c2 c3 c4 c5))
(pop 1)

; 2. Verify 2-coloring is unsatisfiable (graph contains triangles)
(push 1)
(assert (<= c0 1))
(assert (<= c1 1))
(assert (<= c2 1))
(assert (<= c3 1))
(assert (<= c4 1))
(assert (<= c5 1))
(check-sat)
(pop 1)
(exit)
