Attribute VB_Name = "TestHarness"
Option Explicit

Public Sub RunBenchmark(ByVal inputPath As String, Optional ByVal iterations As Long = 1)
    Dim fileNum As Integer
    Dim content As String
    fileNum = FreeFile
    Open inputPath For Input As #fileNum
    content = Input$(LOF(fileNum), #fileNum)
    Close #fileNum

    Dim size As Long
    Dim leftMat() As Double
    Dim rightMat() As Double
    Code.ParseMatrices content, size, leftMat, rightMat

    Dim i As Long
    Dim output As String
    If iterations < 1 Then iterations = 1
    For i = 1 To iterations
        output = Code.MultiplyMatrices(size, leftMat, rightMat)
    Next i
    Debug.Print output
End Sub
