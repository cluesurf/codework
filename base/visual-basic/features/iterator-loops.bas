Option Explicit

Public Function TotalWordLength() As Long
    Dim Words As Variant
    Dim Word As Variant
    Dim Total As Long
    Words = Array("ant", "bear", "cat")
    For Each Word In Words
        Total = Total + Len(Word)
    Next Word
    TotalWordLength = Total
End Function

Public Sub Main()
    Debug.Print TotalWordLength() ' 10
End Sub
