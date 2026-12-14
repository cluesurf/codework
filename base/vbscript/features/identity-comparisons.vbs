Class Node
    Public Value
End Class

Dim first, second, same
Set first = New Node : first.Value = 1
Set second = New Node : second.Value = 1
Set same = first

WScript.Echo (first.Value = second.Value) ' True (value equality)
WScript.Echo (first Is same)              ' True (same reference)
WScript.Echo (first Is second)            ' False (distinct instances)
