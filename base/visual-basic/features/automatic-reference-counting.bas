Option Explicit

' Class module TrackedBuffer.cls uses COM reference counting
Public Label As String
Public Log As Collection

Private Sub Class_Terminate()
    Log.Add "released:" & Label
End Sub

' Caller:
' Dim First As New TrackedBuffer, Second As TrackedBuffer
' First.Label = "alpha": Set First.Log = Events
' Set Second = First ' Refcount = 2
' Set First = Nothing ' Refcount = 1 (still alive)
' Set Second = Nothing ' Refcount = 0 -> Class_Terminate runs immediately
