Option _Explicit

Print PickLabel$(-1)
Print PickLabel$(0)
End

Function PickLabel$ (flag As Integer)
    If flag <> 0 Then
        Dim label As String
        label = "enabled"
    Else
        label = "disabled"
    End If
    PickLabel$ = label
End Function
