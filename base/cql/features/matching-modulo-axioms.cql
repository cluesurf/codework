typeside Multiset = literal {
  types Elem MSet
  constants a b c : Elem
  functions
    one : Elem -> MSet
    join : MSet, MSet -> MSet
  equations
    forall x y z:MSet, join(join(x, y), z) = join(x, join(y, z))
    forall x y:MSet, join(x, y) = join(y, x)
    forall x:MSet, join(x, x) = x
}
