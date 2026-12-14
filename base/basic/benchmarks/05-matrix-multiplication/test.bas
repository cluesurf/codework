' Harness for BASIC matrix multiplication
#include once "code.bas"

Dim As String inputPath = ""
Dim As Long iterations = 1
Dim As Long argIndex = 1

Do While Len(Command(argIndex)) > 0
    Dim As String token = Command(argIndex)
    If token = "--iterations" AndAlso Len(Command(argIndex + 1)) > 0 Then
        Dim As Long parsed = ValInt(Command(argIndex + 1))
        If parsed > 0 Then iterations = parsed
        argIndex += 2
    ElseIf Len(inputPath) = 0 Then
        inputPath = token
        argIndex += 1
    Else
        argIndex += 1
    End If
Loop

Dim As Integer handle = FreeFile
Open inputPath For Binary Access Read As #handle
Dim As Long fileSize = Lof(handle)
Dim As String content = Space(fileSize)
If fileSize > 0 Then Get #handle, , content
Close #handle

Dim As Long size = 0
Dim leftMat() As Double
Dim rightMat() As Double
ParseMatrices(content, size, leftMat(), rightMat())

Dim As String output = ""
For i As Long = 1 To iterations
    output = MultiplyMatrices(size, leftMat(), rightMat())
Next
Print output
