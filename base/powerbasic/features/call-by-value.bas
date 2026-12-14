#COMPILE EXE
#DIM ALL

FUNCTION AddTenLocally(BYVAL amount AS LONG) AS LONG
  amount = amount + 10
  FUNCTION = amount
END FUNCTION

FUNCTION PBMAIN() AS LONG
  LOCAL price, updated AS LONG
  price = 50
  updated = AddTenLocally(price)
  STDOUT "returned=" & FORMAT$(updated) & " price=" & FORMAT$(price)
END FUNCTION
