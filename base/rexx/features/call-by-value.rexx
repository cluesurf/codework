/* Routine parameters receive copies inside isolated PROCEDURE frames */
price = 50
updated = add_ten_locally(price)
say updated price
exit 0

add_ten_locally: procedure
  parse arg amount
  amount = amount + 10
  return amount
