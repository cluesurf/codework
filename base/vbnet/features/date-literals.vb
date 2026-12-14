Imports System

Module Program
    Sub Main()
        Dim landing As Date = #7/20/1969#
        Console.WriteLine($"({landing.Year}, {landing.Month}, {landing.Day})")
        Console.WriteLine(landing.AddDays(1).ToString("yyyy-MM-dd"))
    End Sub
End Module
