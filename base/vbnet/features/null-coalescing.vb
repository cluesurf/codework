Imports System

Module Program
    Function ResolveTimeout(timeout As Integer?) As Integer
        Return If(timeout, 30)
    End Function

    Sub Main()
        Console.WriteLine(ResolveTimeout(Nothing))
        Console.WriteLine(ResolveTimeout(0))
        Console.WriteLine(ResolveTimeout(10))
    End Sub
End Module
