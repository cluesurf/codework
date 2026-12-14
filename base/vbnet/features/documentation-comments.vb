Imports System

Public Module MathTools
    ''' <summary>Doubles the supplied integer.</summary>
    ''' <param name="n">The integer value to multiply by two.</param>
    ''' <returns>Twice the input value.</returns>
    Public Function [Double](n As Integer) As Integer
        Return n * 2
    End Function

    Sub Main()
        Console.WriteLine([Double](6))
    End Sub
End Module
