Dim count% As Integer
Dim scores%(1 To 2)
Dim meta$ As String

count% = 2
scores%(1) = 10
scores%(2) = 20
meta$ = "active=1"

Print count% + (UBound(scores%) - LBound(scores%) + 1)
End
