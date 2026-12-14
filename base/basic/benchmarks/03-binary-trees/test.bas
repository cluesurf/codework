' Harness for BASIC binary trees
#include once "code.bas"

Dim As Long maxDepth = 14
Dim As Long iterations = 1
Dim As Boolean sawDepth = False
Dim As Long argIndex = 1

Do While Len(Command(argIndex)) > 0
    Dim As String token = Command(argIndex)
    If token = "--iterations" AndAlso Len(Command(argIndex + 1)) > 0 Then
        Dim As Long parsed = ValInt(Command(argIndex + 1))
        If parsed > 0 Then iterations = parsed
        argIndex += 2
    ElseIf Not sawDepth Then
        maxDepth = ValInt(token)
        sawDepth = True
        argIndex += 1
    Else
        argIndex += 1
    End If
Loop

Dim As String output = ""
For i As Long = 1 To iterations
    output = RunBinaryTrees(maxDepth)
Next
Print output
