Dim As Integer items(0 To 4) = {3, -1, 4, -2, 5}
Dim As Integer total = 0
For i As Integer = LBound(items) To UBound(items)
    If items(i) < 0 Then Continue For
    total += items(i)
Next i
Print total
