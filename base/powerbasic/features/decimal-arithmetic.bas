#COMPILE EXE
#DIM ALL

FUNCTION PBMAIN() AS LONG
  LOCAL a, b, target, price, total AS CURRENCY
  a = 0.1@@
  b = 0.2@@
  target = 0.3@@
  price = 19.99@@
  total = price * 3
  STDOUT "exact=" & FORMAT$(a + b = target) & " total=" & FORMAT$(total, "0.00")
END FUNCTION
