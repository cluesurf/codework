' Class module: ResourceHandle.cls
Option Explicit

Public CleanupLog As Collection

Private Sub Class_Terminate()
    If Not CleanupLog Is Nothing Then CleanupLog.Add "released"
End Sub

' Caller:
Public Sub DemoFinalizer()
    Dim log As New Collection, handle As New ResourceHandle
    Set handle.CleanupLog = log
    Set handle = Nothing ' triggers Class_Terminate immediately
End Sub
