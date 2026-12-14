method BlockScopeDemo() returns (innerTotal: int, outerTotal: int)
  ensures innerTotal == 25 && outerTotal == 10
{
  var total := 10;
  {
    var total := 25;
    innerTotal := total;
  }
  outerTotal := total;
}

method Main() {
  var inner, outer := BlockScopeDemo();
  assert inner == 25 && outer == 10;
  print "(", inner, ", ", outer, ")\n";
}
