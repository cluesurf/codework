' Harness for BASIC prime sieve
#include once "code.bas"

Dim As Long limit = 1000000
Dim As Long iterations = 1
Dim As Boolean sawLimit = False
Dim As Long argIndex = 1

Do While Len(Command(argIndex)) > 0
    Dim As String token = Command(argIndex)
    If token = "--iterations" AndAlso Len(Command(argIndex + 1)) > 0 Then
        Dim As Long parsed = ValInt(Command(argIndex + 1))
        If parsed > 0 Then iterations = parsed
        argIndex += 2
    ElseIf Not sawLimit Then
        limit = ValInt(token)
        sawLimit = True
        argIndex += 1
    Else
        argIndex += 1
    End If
Loop

Dim As SieveResult result
For i As Long = 1 To iterations
    result = SievePrimes(limit)
Next
Print Str(result.primeCount) & " " & Str(result.lastPrime) & " " & Str(result.primeSum)
