Dim As Integer total = 10
Dim As Integer innerTotal = 0

Scope
    Dim As Integer total = 25
    innerTotal = total
End Scope

Print innerTotal, total
