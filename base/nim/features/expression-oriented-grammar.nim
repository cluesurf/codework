proc parity(n: int): string =
  let label =
    if n mod 2 == 0:
      "even"
    else:
      "odd"
  label

echo parity(4)
echo parity(7)
