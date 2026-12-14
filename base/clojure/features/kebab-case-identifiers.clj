(defn compute-net-total [gross-amount discount-amount]
  (- gross-amount discount-amount))

(def regular-total (compute-net-total 100 15))
(def full-price-total (compute-net-total 40 0))

(println regular-total)    ; => 85
(println full-price-total) ; => 40
