Option Explicit

Public Function TotalWordLength() As Long
    Dim words As Variant
    Dim word As Variant
    Dim total As Long
    words = Array("ant", "bear", "cat")
    For Each word In words
        total = total + Len(word)
    Next word
    TotalWordLength = total ' 10
End Function
