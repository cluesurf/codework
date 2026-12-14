; 8-Queens problem in quantifier-free linear integer arithmetic (SMT-LIB 2.6)
(set-logic QF_LIA)

(declare-const q0 Int)
(declare-const q1 Int)
(declare-const q2 Int)
(declare-const q3 Int)
(declare-const q4 Int)
(declare-const q5 Int)
(declare-const q6 Int)
(declare-const q7 Int)

; Column bounds: each queen sits in columns 0 through 7
(assert (and (<= 0 q0) (<= q0 7)))
(assert (and (<= 0 q1) (<= q1 7)))
(assert (and (<= 0 q2) (<= q2 7)))
(assert (and (<= 0 q3) (<= q3 7)))
(assert (and (<= 0 q4) (<= q4 7)))
(assert (and (<= 0 q5) (<= q5 7)))
(assert (and (<= 0 q6) (<= q6 7)))
(assert (and (<= 0 q7) (<= q7 7)))

; Distinct columns
(assert (distinct q0 q1 q2 q3 q4 q5 q6 q7))

; Distinct rising diagonals (q_i + i)
(assert (distinct
  (+ q0 0) (+ q1 1) (+ q2 2) (+ q3 3)
  (+ q4 4) (+ q5 5) (+ q6 6) (+ q7 7)))

; Distinct falling diagonals (q_i - i)
(assert (distinct
  (- q0 0) (- q1 1) (- q2 2) (- q3 3)
  (- q4 4) (- q5 5) (- q6 6) (- q7 7)))
