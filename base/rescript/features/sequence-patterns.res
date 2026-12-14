let rec lastOf = (fallback: int, items: list<int>): int =>
  switch items {
  | list{} => fallback
  | list{last} => last
  | list{_, ...tail} => lastOf(fallback, tail)
  }

let endsSum = (items: list<int>): int =>
  switch items {
  | list{} => 0
  | list{only} => only
  | list{first, ...rest} => first + lastOf(first, rest)
  }

assert(endsSum(list{10, 20, 30, 5}) == 15)
assert(endsSum(list{9}) == 9)
assert(endsSum(list{}) == 0)
Console.log((endsSum(list{10, 20, 30, 5}), endsSum(list{9}), endsSum(list{})))
