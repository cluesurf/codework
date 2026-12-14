method InspectPrimes() returns (len: int, first: int, last: int)
  ensures len == 5 && first == 2 && last == 11
{
  var primes := new int[5] [2, 3, 5, 7, 11];
  len := primes.Length;
  first := primes[0];
  last := primes[primes.Length - 1];
}

method Main() {
  var len, first, last := InspectPrimes();
  assert len == 5 && first == 2 && last == 11;
  print "(", len, ", ", first, ", ", last, ")\n";
}
