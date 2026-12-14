compute-net-total : (Int, Int) ->{} Int
compute-net-total(gross-amount, discount-amount) =
  gross-amount - discount-amount

net = compute-net-total(120, 25)
