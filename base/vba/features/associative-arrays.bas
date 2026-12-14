Option Explicit

Public Function LookupScore() As Long
    Dim scores As Object
    Set scores = CreateObject("Scripting.Dictionary")
    scores("ada") = 95
    scores("lin") = 88
    scores("sam") = 91
    scores("lin") = 92
    LookupScore = scores("lin") ' 92
End Function
