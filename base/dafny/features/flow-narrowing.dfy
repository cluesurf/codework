trait Value {}

class TextValue extends Value {
  const text: string
  constructor(s: string) ensures text == s { text := s; }
}

class NumberValue extends Value {
  const amount: int
  constructor(n: int) ensures amount == n { amount := n; }
}

function Measure(v: Value): int
  reads v
{
  if v is TextValue then |(v as TextValue).text|
  else if v is NumberValue then (v as NumberValue).amount
  else 0
}

method Main() {
  var a: Value := new TextValue("ada");
  var b: Value := new NumberValue(42);
  assert Measure(a) == 3 && Measure(b) == 42;
  print Measure(a), ", ", Measure(b), "\n";
}
