Dim releaseLog
releaseLog = ""

Class TrackedBuffer
    Public Label
    Private Sub Class_Terminate()
        releaseLog = releaseLog & Label
    End Sub
End Class

Dim first, second
Set first = New TrackedBuffer : first.Label = "alpha"
Set second = first
Set first = Nothing  ' still alive via second
WScript.Echo "After first cleared: " & releaseLog
Set second = Nothing ' refcount hits 0 -> Class_Terminate runs now
WScript.Echo "After second cleared: " & releaseLog
