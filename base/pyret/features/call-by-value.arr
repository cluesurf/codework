fun add-ten-locally(amount :: Number) -> Number block:
  var local-amount = amount
  local-amount := local-amount + 10
  local-amount
end

price = 50
updated = add-ten-locally(price)

check:
  updated is 60
  price is 50
end
