Function PickLabel(flag)
    If flag Then
        Dim label
        label = "active"
    Else
        label = "idle"
    End If
    PickLabel = label
End Function

WScript.Echo PickLabel(True)
