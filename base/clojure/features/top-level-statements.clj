;; Top-level forms execute directly in order without a class or main wrapper.
(def factor-a 6)
(def factor-b 7)
(def total (* factor-a factor-b))

(println total) ; => 42
