' Harness for BASIC hello world
#include once "code.bas"

Dim As Long iterations = 1
Dim As Long argIndex = 1
Do While Len(Command(argIndex)) > 0
    If Command(argIndex) = "--iterations" AndAlso Len(Command(argIndex + 1)) > 0 Then
        Dim As Long parsed = ValInt(Command(argIndex + 1))
        If parsed > 0 Then iterations = parsed
        argIndex += 2
    Else
        argIndex += 1
    End If
Loop

Dim As String message = ""
For i As Long = 1 To iterations
    message = Greet()
Next
Print message
