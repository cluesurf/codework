#let add-ten-locally(amount) = {
  amount = amount + 10
  amount
}

#let price = 50
#let adjusted = add-ten-locally(price)

#assert.eq(adjusted, 60)
#assert.eq(price, 50)
