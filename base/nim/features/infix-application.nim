proc divides(a, b: int): bool =
  b mod a == 0

proc `|?`(a, b: int): bool =
  divides(a, b)

echo 3.divides 12
echo 5.divides 12
echo 3 |? 12
