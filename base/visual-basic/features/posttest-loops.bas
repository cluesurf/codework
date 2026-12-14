Option Explicit

Public Function CountDigits(ByVal N As Long) As Long
    Dim Digits As Long
    Do
        N = N \ 10
        Digits = Digits + 1
    Loop While N > 0
    CountDigits = Digits
End Function

Public Sub Main()
    Debug.Print CountDigits(0), CountDigits(420) ' 1  3
End Sub
