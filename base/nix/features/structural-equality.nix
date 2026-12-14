let
  makeNode = label: children: { inherit label children; };
  left = makeNode "a" [ 1 2 ];
  right = makeNode "a" [ 1 2 ];
  other = makeNode "a" [ 1 3 ];
in
assert left == right;
assert left != other;
{
  sameValuesEqual = left == right;
  differentValuesEqual = left == other;
}
