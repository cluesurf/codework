Imports System

Module Program
    Private probeCount As Integer = 0

    Function SafeDivides(divisor As Integer, dividend As Integer) As Boolean
        Return divisor <> 0 AndAlso (dividend Mod divisor = 0)
    End Function

    Function ProbeSideEffect() As Boolean
        probeCount += 1
        Return True
    End Function

    Sub Main()
        Dim divides As Boolean = SafeDivides(0, 10)
        Dim skipped As Boolean = True OrElse ProbeSideEffect()
        Console.WriteLine($"divides={divides}, skipped={skipped}, probeCount={probeCount}")
    End Sub
End Module
