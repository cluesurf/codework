proc powerFixed(base: int, exponent: static[int]): int =
  when exponent == 0:
    1
  else:
    base * powerFixed(base, exponent - 1)

echo powerFixed(4, 3)
echo powerFixed(2, 5)
