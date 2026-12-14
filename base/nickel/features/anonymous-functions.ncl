let make_adder = fun step =>
  (fun value => value + step)
in
let add_five = make_adder 5 in
{
  five_plus_seven = add_five 7,
  ten_plus_three = make_adder 10 3,
}
