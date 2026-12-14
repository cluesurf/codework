# Nickel applies binary operators (%, ==, |>) in infix position.
let divides = fun divisor dividend =>
  dividend % divisor == 0
in
{
  divides_three = 12 |> divides 3,
  divides_five = 12 |> divides 5,
}
