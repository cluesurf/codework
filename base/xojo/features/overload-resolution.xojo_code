Function Describe(value As Integer) As String
  Return "int: " + value.ToString
End Function

Function Describe(value As String) As String
  Return "text: " + value
End Function

Function Describe(first As Integer, second As Integer) As String
  Return "pair: " + (first + second).ToString
End Function

Function CheckOverloads() As Boolean
  Return Describe(7) = "int: 7" And Describe("ok") = "text: ok" And Describe(2, 3) = "pair: 5"
End Function
