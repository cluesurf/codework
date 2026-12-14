' Harness for BASIC word frequency
#include once "code.bas"

Dim As String inputPath = ""
Dim As Long topN = 10
Dim As Long iterations = 1
Dim As Long positional = 0
Dim As Long argIndex = 1

Do While Len(Command(argIndex)) > 0
    Dim As String token = Command(argIndex)
    If token = "--iterations" AndAlso Len(Command(argIndex + 1)) > 0 Then
        Dim As Long parsed = ValInt(Command(argIndex + 1))
        If parsed > 0 Then iterations = parsed
        argIndex += 2
    Else
        positional += 1
        If positional = 1 Then
            inputPath = token
        ElseIf positional = 2 Then
            topN = ValInt(token)
        End If
        argIndex += 1
    End If
Loop

Dim As Integer handle = FreeFile
Open inputPath For Binary Access Read As #handle
Dim As Long fileSize = Lof(handle)
Dim raw() As UByte
If fileSize > 0 Then
    ReDim raw(0 To fileSize - 1)
    Get #handle, , raw(0), fileSize
Else
    ReDim raw(0 To 0)
End If
Close #handle

Dim As String output = ""
For i As Long = 1 To iterations
    output = CountWords(raw(), fileSize, topN)
Next
Print output
