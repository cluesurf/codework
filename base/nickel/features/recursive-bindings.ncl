let rec factorial = fun number =>
  if number <= 1 then
    1
  else
    number * factorial (number - 1)
in
{
  five = factorial 5,
  zero = factorial 0,
}
