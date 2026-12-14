' Class module TrackedBuffer.cls:
' Public Label As String
' Private Sub Class_Terminate(): CleanupLog.Add Label: End Sub
Option Explicit

Public Sub DemoRefCounting()
    Dim first As New TrackedBuffer
    Dim second As TrackedBuffer
    first.Label = "alpha"
    Set second = first     ' refcount = 2
    Set first = Nothing    ' refcount = 1; still alive
    Set second = Nothing   ' refcount = 0; Class_Terminate fires immediately
End Sub
