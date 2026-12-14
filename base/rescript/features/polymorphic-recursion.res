type rec nest<'a> =
  | Leaf('a)
  | Branch(nest<('a, 'a)>)

let rec depth: 'a. nest<'a> => int = tree =>
  switch tree {
  | Leaf(_) => 0
  | Branch(inner) => 1 + depth(inner)
  }

let shallow = depth(Leaf(1))
let nested = depth(Branch(Branch(Leaf(((1, 2), (3, 4))))))

assert(shallow == 0)
assert(nested == 2)
Console.log((shallow, nested))
