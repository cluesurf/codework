; 3-Coloring of the 6-vertex triangular prism graph (SMT-LIB 2.6)
(set-logic QF_LIA)

(declare-const c0 Int)
(declare-const c1 Int)
(declare-const c2 Int)
(declare-const c3 Int)
(declare-const c4 Int)
(declare-const c5 Int)

; Color domain: 0, 1, or 2
(assert (and (<= 0 c0) (<= c0 2)))
(assert (and (<= 0 c1) (<= c1 2)))
(assert (and (<= 0 c2) (<= c2 2)))
(assert (and (<= 0 c3) (<= c3 2)))
(assert (and (<= 0 c4) (<= c4 2)))
(assert (and (<= 0 c5) (<= c5 2)))

; Adjacency constraints (9 edges forming two triangles linked by a matching)
(assert (distinct c0 c1))
(assert (distinct c0 c2))
(assert (distinct c1 c2))
(assert (distinct c1 c3))
(assert (distinct c2 c4))
(assert (distinct c3 c4))
(assert (distinct c3 c5))
(assert (distinct c4 c5))
(assert (distinct c0 c5))

; Symmetry breaking on the first edge
(assert (= c0 0))
(assert (= c1 1))
