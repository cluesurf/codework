Option Explicit

Public Const MAX_RETRIES As Long = 3

Public Function TotalAttempts(ByVal Extra As Long) As Long
    TotalAttempts = MAX_RETRIES + Extra
End Function

Public Sub Main()
    Debug.Print TotalAttempts(2) ' 5
End Sub
