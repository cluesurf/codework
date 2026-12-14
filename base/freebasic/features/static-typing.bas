Function lineTotal(ByVal unitPrice As Integer, ByVal quantity As Integer) As Integer
    Return unitPrice * quantity
End Function

Dim As Integer total = lineTotal(15, 3)
Print total
