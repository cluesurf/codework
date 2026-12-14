Option Explicit

' Class module ScopeGuard.cls
Public Name As String
Public Log As Collection

Private Sub Class_Terminate()
    Log.Add "drop:" & Name
End Sub

' Caller releases Inner then Outer deterministically:
' Set Inner = Nothing ' appends "drop:inner"
' Set Outer = Nothing ' appends "drop:outer"
