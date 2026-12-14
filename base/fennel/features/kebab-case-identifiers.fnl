(fn compute-net-total [gross-amount discount-amount]
  (- gross-amount discount-amount))

(print (compute-net-total 100 15))
(print (compute-net-total 40 0))
