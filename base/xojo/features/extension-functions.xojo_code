Module StringExtensions
  Public Function Words(Extends text As String) As String()
    Return text.Split(" ")
  End Function
End Module

Function CountWords() As Integer
  Var parts() As String = "alpha beta gamma".Words()
  Return parts.Count
End Function
