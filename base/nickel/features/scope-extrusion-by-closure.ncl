let make_adder = fun offset =>
  fun value => value + offset
in
let add_seven = make_adder 7 in
let add_ten = make_adder 10 in
{
  from_seven = add_seven 5,
  from_ten = add_ten 5,
}
