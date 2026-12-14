Attribute VB_Name = "TestHarness"
Option Explicit

Public Sub RunBenchmark(Optional ByVal maxDepth As Long = 14, Optional ByVal iterations As Long = 1)
    Dim i As Long
    Dim output As String
    If iterations < 1 Then iterations = 1
    For i = 1 To iterations
        output = Code.RunBinaryTrees(maxDepth)
    Next i
    Debug.Print output
End Sub
