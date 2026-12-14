let make_node = fun name values =>
  {
    name = name,
    values = values,
  }
in
let left = make_node "a" [1, 2] in
let right = make_node "a" [1, 2] in
let other = make_node "a" [1, 3] in
{
  same_structure = left == right,
  different_values = left == other,
}
