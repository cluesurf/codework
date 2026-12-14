Dim Shared As Integer probeCount = 0

Function safeDivides(ByVal divisor As Integer, ByVal dividend As Integer) As Boolean
    Return (divisor <> 0) AndAlso ((dividend Mod divisor) = 0)
End Function

Function probeSideEffect() As Boolean
    probeCount += 1
    Return True
End Function

Dim As Boolean d = safeDivides(0, 10)
Dim As Boolean r = True OrElse probeSideEffect()
Print d, r, probeCount
