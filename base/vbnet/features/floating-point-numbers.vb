Imports System
Imports System.Globalization

Module Program
    Function CircleArea(radius As Double) As Double
        Return 3.141592653589793 * radius * radius
    End Function

    Sub Main()
        Dim area As Double = CircleArea(2.5)
        Dim infinityValue As Double = 1.0 / 0.0
        Dim notANumber As Double = 0.0 / 0.0
        Console.WriteLine(area.ToString("R", CultureInfo.InvariantCulture))
        Console.WriteLine($"isInfinity={Double.IsInfinity(infinityValue)}, isNaN={Double.IsNaN(notANumber)}, nanNeqSelf={notANumber <> notANumber}")
    End Sub
End Module
