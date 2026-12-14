def add-ten-locally [amount: int]: nothing -> int {
  mut local_amount = $amount
  $local_amount = $local_amount + 10
  $local_amount
}

mut price = 50
let returned = (add-ten-locally $price)

print { returned: $returned, caller_price: $price }
