Option Explicit

Public Function PickLabel(ByVal Flag As Boolean) As String
    If Flag Then
        Dim Label As String
        Label = "active"
    Else
        Label = "idle"
    End If
    ' Dim declarations are scoped to the entire procedure
    PickLabel = Label
End Function

Public Sub Main()
    Debug.Print PickLabel(True), PickLabel(False)
End Sub
