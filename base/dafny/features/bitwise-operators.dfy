method Main() {
  var maskA: bv4 := 0xC; // 1100 (12)
  var maskB: bv4 := 0xA; // 1010 (10)
  var andVal: bv4 := maskA & maskB;
  var orVal: bv4 := maskA | maskB;
  var xorVal: bv4 := maskA ^ maskB;
  var notVal: bv4 := !maskA;
  assert andVal == 8 && orVal == 14 && xorVal == 6 && notVal == 3;
  print andVal, ", ", orVal, ", ", xorVal, ", ", notVal, "\n";
}
