Imports System

Module Program
    Sub Main()
        Dim point As (x As Integer, y As Integer) = (3, 4)
        Dim sum As Integer = point.x + point.Item2
        Console.WriteLine($"x={point.x}, y={point.Item2}, sum={sum}")
    End Sub
End Module
