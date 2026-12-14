fn compute-net-total {|gross-amount discount-amount|
    put (- $gross-amount $discount-amount)
}

put (compute-net-total 250 45)
