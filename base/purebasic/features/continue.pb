EnableExplicit

Dim items.i(4)
items(0) = 3 : items(1) = -1 : items(2) = 4 : items(3) = -2 : items(4) = 5

Define i.i, total.i = 0
For i = 0 To ArraySize(items())
  If items(i) < 0
    Continue
  EndIf
  total + items(i)
Next i
Debug total
