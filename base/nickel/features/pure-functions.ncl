# All Nickel functions are pure and referentially transparent with no ambient I/O.
let square_sum : Number -> Number -> Number = fun first second =>
  first * first + second * second
in
{
  result = square_sum 3 4,
}
