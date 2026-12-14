Class Meters
    Public Value
    Public Default Property Get AsText()
        AsText = CStr(Value) & "m"
    End Property
End Class

Function WalkDistance(d)
    Dim m
    Set m = New Meters
    m.Value = CInt(d)
    WalkDistance = m & ""
End Function

WScript.Echo WalkDistance(5) ' 5m
