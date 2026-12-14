; 0/1 Knapsack constraint model over 6 items with capacity 15 (SMT-LIB 2.6)
(set-logic QF_LIA)

(declare-const x1 Int)
(declare-const x2 Int)
(declare-const x3 Int)
(declare-const x4 Int)
(declare-const x5 Int)
(declare-const x6 Int)
(declare-const total_weight Int)
(declare-const total_value Int)

; Binary selection variables
(assert (and (<= 0 x1) (<= x1 1)))
(assert (and (<= 0 x2) (<= x2 1)))
(assert (and (<= 0 x3) (<= x3 1)))
(assert (and (<= 0 x4) (<= x4 1)))
(assert (and (<= 0 x5) (<= x5 1)))
(assert (and (<= 0 x6) (<= x6 1)))

; Item weights: [2, 3, 4, 5, 9, 7]
(assert (= total_weight
  (+ (* 2 x1) (* 3 x2) (* 4 x3) (* 5 x4) (* 9 x5) (* 7 x6))))

; Item values: [10, 14, 16, 20, 35, 29]
(assert (= total_value
  (+ (* 10 x1) (* 14 x2) (* 16 x3) (* 20 x4) (* 35 x5) (* 29 x6))))

; Integer capacity constraint
(assert (<= total_weight 15))
