;; Clojure supports `N` for arbitrary-precision BigInt and `M` for BigDecimal.
(def small 255N)
(def wide 1000000000000000000000N)
(def ratio 0.5M)

(println (type small)) ; => clojure.lang.BigInt
(println (type wide))  ; => clojure.lang.BigInt
(println (type ratio)) ; => java.math.BigDecimal
(println [small ratio])
