def compute-net-total [gross-amount: int, discount-amount: int]: nothing -> int {
  $gross-amount - $discount-amount
}

print (compute-net-total 100 15)
print (compute-net-total 40 0)
