(defn compute-net-total [gross-amount discount-amount]
  (- gross-amount discount-amount))

(assert (= (compute-net-total 120 25) 95))
(js/console.log (compute-net-total 120 25))
