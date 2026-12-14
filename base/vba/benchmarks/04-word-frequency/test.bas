Attribute VB_Name = "TestHarness"
Option Explicit

Public Sub RunBenchmark(ByVal inputPath As String, Optional ByVal topN As Long = 10, Optional ByVal iterations As Long = 1)
    Dim fileNum As Integer
    Dim fileSize As Long
    Dim rawBytes() As Byte
    Dim i As Long
    Dim output As String

    fileNum = FreeFile
    Open inputPath For Binary Access Read As #fileNum
    fileSize = LOF(fileNum)
    If fileSize > 0 Then
        ReDim rawBytes(0 To fileSize - 1)
        Get #fileNum, , rawBytes
    End If
    Close #fileNum

    If iterations < 1 Then iterations = 1
    If fileSize = 0 Then
        output = "total 0 unique 0"
    Else
        For i = 1 To iterations
            output = Code.CountWords(rawBytes, topN)
        Next i
    End If
    Debug.Print output
End Sub
