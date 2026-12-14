#let compute-net-total(gross-amount, discount-amount) = {
  gross-amount - discount-amount
}

#assert.eq(compute-net-total(100, 15), 85)
#assert.eq(compute-net-total(40, 0), 40)
