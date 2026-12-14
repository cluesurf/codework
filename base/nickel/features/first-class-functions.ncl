let add_one = fun value => value + 1 in
let square = fun value => value * value in
let apply_all = fun operations initial =>
  std.array.fold_left (fun accumulator operation => operation accumulator) initial operations
in
{
  result = apply_all [add_one, square] 3,
}
