/* Doubles an integer value.

   :arg n: Input integer to multiply by two.
   :type n: int

   :returns: Twice the value of ``n``.
   :rtype: int
*/
public proc double(n: int): int {
  return n * 2;
}

assert(double(6) == 12);
writeln(double(6));
