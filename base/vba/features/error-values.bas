Option Explicit

Public Function SafeDividePlusFive(ByVal divisor As Double) As Variant
    Dim quotient As Variant
    If divisor = 0 Then
        quotient = CVErr(2007) ' #DIV/0!
    Else
        quotient = 10 / divisor
    End If
    If IsError(quotient) Then
        SafeDividePlusFive = quotient
    Else
        SafeDividePlusFive = quotient + 5
    End If
End Function
