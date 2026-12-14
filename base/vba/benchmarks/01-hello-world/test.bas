Attribute VB_Name = "TestHarness"
Option Explicit

Public Sub RunBenchmark(Optional ByVal iterations As Long = 1)
    Dim i As Long
    Dim message As String
    If iterations < 1 Then iterations = 1
    For i = 1 To iterations
        message = Code.Greet()
    Next i
    Debug.Print message
End Sub
