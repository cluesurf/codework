Option Explicit

Public Function IncrementCount() As Long
    Dim TotalCount As Long
    TotalCount = 0
    totalcount = totalcount + 1
    TOTALCOUNT = TOTALCOUNT + 1
    IncrementCount = TOTALCOUNT
End Function

Public Sub Main()
    Debug.Print IncrementCount() ' 2
End Sub
