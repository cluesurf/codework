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

Private Function SplitArgs(ByVal raw As String) As String()
    Dim trimmed As String
    trimmed = Trim$(raw)
    If Len(trimmed) = 0 Then
        Dim emptyArr() As String
        ReDim emptyArr(0 To -1)
        SplitArgs = emptyArr
        Exit Function
    End If
    Dim parts() As String
    parts = Split(trimmed, " ")
    Dim outArr() As String
    Dim count As Long
    Dim i As Long
    ReDim outArr(0 To UBound(parts))
    For i = LBound(parts) To UBound(parts)
        If Len(parts(i)) > 0 Then
            outArr(count) = parts(i)
            count = count + 1
        End If
    Next i
    If count > 0 Then ReDim Preserve outArr(0 To count - 1)
    SplitArgs = outArr
End Function

Public Sub Main()
    Dim args() As String
    Dim iterations As Long
    Dim i As Long
    Dim message As String

    iterations = 1
    args = SplitArgs(Command$())
    i = 0
    Do While i <= UBound(args)
        If args(i) = "--iterations" And i + 1 <= UBound(args) Then
            If CLng(Val(args(i + 1))) > 0 Then iterations = CLng(Val(args(i + 1)))
            i = i + 2
        Else
            i = i + 1
        End If
    Loop

    For i = 1 To iterations
        message = Code.Greet()
    Next i
    WriteLine message
End Sub
