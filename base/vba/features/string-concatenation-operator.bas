Option Explicit

Public Function FullName() As String
    Dim firstName As String
    Dim lastName As String
    firstName = "Ada"
    lastName = "Lovelace"
    FullName = firstName & " " & lastName
End Function
