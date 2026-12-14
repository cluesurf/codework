Option Explicit

' Double the input value and return the product
Public Function DoubleValue(ByVal N As Long) As Long
    DoubleValue = N * 2 ' Multiply input by 2
End Function

Public Sub Main()
    Debug.Print DoubleValue(21) ' 42
End Sub
