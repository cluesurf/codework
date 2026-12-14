; Verification queries for 8-Queens
(set-option :produce-models true)

; 1. Verify a valid 8-Queens placement exists and extract witness columns
(push 1)
(check-sat)
(get-value (q0 q1 q2 q3 q4 q5 q6 q7))
(pop 1)

; 2. Verify a diagonal conflict is rejected (unsat)
(push 1)
(assert (= (+ q0 0) (+ q1 1)))
(check-sat)
(pop 1)
(exit)
