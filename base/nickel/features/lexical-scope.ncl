let base = 10 in
let add_base = fun value => value + base in
let caller_result =
  let base = 100 in
  add_base 5
in
{
  result = caller_result,
}
