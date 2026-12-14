let read_at = fun numbers index =>
  std.array.at index numbers
in
let numbers = [10, 20, 30] in
{
  valid = read_at numbers 2,
  # Evaluating `read_at numbers 5` raises an index-out-of-bounds runtime error.
  index_five_in_bounds = 5 < std.array.length numbers,
}
