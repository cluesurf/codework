Option Explicit

Public Function WalkDistance(ByVal Meters As Double) As String
    WalkDistance = CStr(Meters) & "m"
End Function

Public Sub Main()
    Dim Steps As Integer
    Steps = 5
    ' Integer implicitly widens to Double at the call site
    Debug.Print WalkDistance(Steps) ' 5m
End Sub
