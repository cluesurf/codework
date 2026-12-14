/**
 * Doubles an integer value.
 * @param n The input integer to multiply by two.
 * @returns The product 2 * n.
 */
function Double(n: int): (result: int)
  ensures result == 2 * n
{
  2 * n
}

method Main() {
  var answer := Double(6);
  assert answer == 12;
  print answer, "\n";
}
