Attribute VB_Name = "TestHarness"
Option Explicit

Public Sub RunBenchmark(Optional ByVal limit As Long = 1000000, Optional ByVal iterations As Long = 1)
    Dim i As Long
    Dim output As String
    If iterations < 1 Then iterations = 1
    For i = 1 To iterations
        output = Code.SievePrimes(limit)
    Next i
    Debug.Print output
End Sub
