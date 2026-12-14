# All Nickel bindings are immutable by default; updates build new values.
let base = 10 in
let next = base + 5 in
let count = std.array.fold_left (fun total step => total + step) 0 [1, 1] in
{
  base = base,
  next = next,
  count = count,
}
