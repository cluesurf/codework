Imports System
Imports System.Globalization

Module Program
    Function FormatRow(label As String, value As Double) As String
        Return FormattableString.Invariant($"{label,-6}={value:F2}")
    End Function

    Sub Main()
        Console.WriteLine(FormatRow("pi", 3.14159))
        Console.WriteLine(FormatRow("e", 2.71828))
    End Sub
End Module
