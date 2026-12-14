Imports System

Module Program
    ' VB.NET checks integer overflow by default, throwing OverflowException.
    Function CheckedAdd(left As Byte, right As Byte) As Byte
        Return left + right
    End Function

    Sub Main()
        Console.WriteLine(CheckedAdd(200, 50))
        Try
            Console.WriteLine(CheckedAdd(250, 10))
        Catch failure As OverflowException
            Console.WriteLine("overflow detected")
        End Try
    End Sub
End Module
