include "code.dfy"

method VerifyNatCommutativity()
{
  var two := Succ(Succ(Zero));
  var three := Succ(Succ(Succ(Zero)));

  AddZeroLeft(three);
  assert AddUnary(Zero, three) == three;

  AddZeroRight(three);
  assert AddUnary(three, Zero) == three;

  AddCommutativity(two, three);
  assert AddUnary(two, three) == AddUnary(three, two);
}
