Dim Shared As Integer baseVal = 10

Function addBase(ByVal x As Integer) As Integer
    Return x + baseVal
End Function

Function caller() As Integer
    Dim As Integer baseVal = 100
    Return addBase(5)
End Function

Print caller()
