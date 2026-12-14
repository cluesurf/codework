Function describe Overload (ByVal value As Integer) As String
    Return "int: " & value
End Function

Function describe Overload (ByVal value As String) As String
    Return "text: " & value
End Function

Function describe Overload (ByVal first As Integer, ByVal second As Integer) As String
    Return "pair: " & (first + second)
End Function

Print describe(7)
Print describe("ok")
Print describe(3, 4)
