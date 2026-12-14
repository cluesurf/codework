Imports System

Module Program
    Sub Main()
        Dim sum As Decimal = 0.1D + 0.2D
        Dim exact As Boolean = (sum = 0.3D)
        Dim total As Decimal = 19.99D * 3D
        Console.WriteLine($"exact={exact}, total={total}")
    End Sub
End Module
