datatype Unary = Zero | Succ(predecessor: Unary)

function AddUnary(a: Unary, b: Unary): Unary
  decreases a
{
  match a
  case Zero => b
  case Succ(p) => Succ(AddUnary(p, b))
}

lemma AddZeroLeft(a: Unary)
  ensures AddUnary(Zero, a) == a
{
}

lemma AddZeroRight(a: Unary)
  ensures AddUnary(a, Zero) == a
  decreases a
{
  match a
  case Zero =>
  case Succ(p) => AddZeroRight(p);
}

lemma AddSuccRight(a: Unary, b: Unary)
  ensures AddUnary(a, Succ(b)) == Succ(AddUnary(a, b))
  decreases a
{
  match a
  case Zero =>
  case Succ(p) => AddSuccRight(p, b);
}

lemma AddCommutativity(a: Unary, b: Unary)
  ensures AddUnary(a, b) == AddUnary(b, a)
  decreases a
{
  match a
  case Zero =>
    AddZeroRight(b);
  case Succ(p) =>
    AddCommutativity(p, b);
    AddSuccRight(b, p);
}
