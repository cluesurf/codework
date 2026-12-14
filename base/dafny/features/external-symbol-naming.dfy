newtype Int32 = x: int | -2147483648 <= x <= 2147483647

function {:extern "math_sum_v1"} ComputeTotal(a: Int32, b: Int32): Int32
  requires -2147483648 <= (a as int) + (b as int) <= 2147483647
{
  a + b
}

method Main() {
  var total := ComputeTotal(11, 9);
  assert total == 20;
  print total, "\n";
}
