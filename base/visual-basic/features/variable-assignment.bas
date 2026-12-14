Option Explicit

Public Function FinalScore() As Long
    Dim Score As Long
    Score = 10
    Score = Score + 15
    Score = 40
    FinalScore = Score
End Function

Public Sub Main()
    Debug.Print FinalScore() ' 40
End Sub
