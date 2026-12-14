Attribute VB_Name = "TestHarness"
Option Explicit

Private Declare Function GetStdHandle Lib "kernel32" (ByVal nStdHandle As Long) As Long
Private Declare Function WriteFile Lib "kernel32" (ByVal hFile As Long, lpBuffer As Any, ByVal nNumberOfBytesToWrite As Long, lpNumberOfBytesWritten As Long, ByVal lpOverlapped As Long) As Long

Private Const STD_OUTPUT_HANDLE As Long = -11&

Private Sub WriteLine(ByVal text As String)
    Dim bytes() As Byte
    Dim written As Long
    Dim handle As Long
    bytes = StrConv(text & vbLf, vbFromUnicode)
    handle = GetStdHandle(STD_OUTPUT_HANDLE)
    If UBound(bytes) >= LBound(bytes) Then
        WriteFile handle, bytes(LBound(bytes)), UBound(bytes) - LBound(bytes) + 1, written, 0&
    End If
End Sub

Public Sub Main()
    Dim raw As String
    Dim parts() As String
    Dim inputPath As String
    Dim topN As Long
    Dim iterations As Long
    Dim positional As Long
    Dim i As Long

    topN = 10
    iterations = 1
    raw = Trim$(Command$())
    If Len(raw) > 0 Then
        parts = Split(raw, " ")
        i = LBound(parts)
        Do While i <= UBound(parts)
            If Len(parts(i)) = 0 Then
                i = i + 1
            ElseIf parts(i) = "--iterations" And i + 1 <= UBound(parts) Then
                If CLng(Val(parts(i + 1))) > 0 Then iterations = CLng(Val(parts(i + 1)))
                i = i + 2
            Else
                positional = positional + 1
                If positional = 1 Then
                    inputPath = parts(i)
                ElseIf positional = 2 Then
                    topN = CLng(Val(parts(i)))
                End If
                i = i + 1
            End If
        Loop
    End If

    Dim fileNum As Integer
    Dim fileSize As Long
    Dim rawBytes() As Byte
    fileNum = FreeFile
    Open inputPath For Binary Access Read As #fileNum
    fileSize = LOF(fileNum)
    If fileSize > 0 Then
        ReDim rawBytes(0 To fileSize - 1)
        Get #fileNum, , rawBytes
    Else
        ReDim rawBytes(0 To 0)
    End If
    Close #fileNum

    Dim output As String
    For i = 1 To iterations
        output = Code.CountWords(rawBytes, fileSize, topN)
    Next i
    WriteLine output
End Sub
