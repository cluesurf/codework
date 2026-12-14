Option Explicit

Public Function PickLabel(ByVal flag As Boolean) As String
    If flag Then
        Dim label As String
        label = "active"
    Else
        label = "inactive"
    End If
    PickLabel = label
End Function
