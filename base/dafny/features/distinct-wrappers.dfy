datatype Celsius = Celsius(value: real)
datatype Fahrenheit = Fahrenheit(value: real)

predicate IsBoiling(temp: Celsius)
{
  temp.value >= 100.0
}

method Main() {
  var boiling := Celsius(100.0);
  var other := Fahrenheit(100.0);
  assert IsBoiling(boiling);
  // IsBoiling(100.0) and IsBoiling(other) are rejected at compile time.
  print IsBoiling(boiling), ", ", other.value, "\n";
}
