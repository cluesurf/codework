let rec factorial = fun number =>
  if number <= 1 then
    1
  else
    number * factorial (number - 1)
in
{
  two_to_100 = std.number.pow 2 100,
  factorial_30 = factorial 30,
}
