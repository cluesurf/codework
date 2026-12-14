proc halvings(n: int): int =
  var current = n
  while current > 1:
    current = current div 2
    inc result

echo halvings(16)
echo halvings(1)
