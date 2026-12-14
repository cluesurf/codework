Option _Explicit

Print LineTotal&(15, 3)
End

Function LineTotal& (unitPrice As Long, quantity As Long)
    LineTotal& = unitPrice * quantity
End Function
