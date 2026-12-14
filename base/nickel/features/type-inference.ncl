let compute_sum : Number =
  let numbers = [1, 2, 3] in
  let doubled = std.array.map (fun value => value * 2) numbers in
  std.array.fold_left (fun total value => total + value) 0 doubled
in
{
  total = compute_sum,
}
