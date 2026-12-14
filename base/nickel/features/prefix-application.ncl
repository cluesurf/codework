let add = fun left right => left + right in
let multiply = fun left right => left * right in
let compute_scaled = fun first second factor =>
  multiply (add first second) factor
in
{
  first = compute_scaled 3 4 5,
  second = compute_scaled 2 6 3,
}
