compute-net-total = (gross-amount, discount-amount) ->
  gross-amount - discount-amount

net-total = compute-net-total 120, 25
console.log net-total
