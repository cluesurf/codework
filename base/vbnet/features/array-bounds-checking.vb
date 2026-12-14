Imports System

Module Program
    Function ReadAt(numbers As Integer(), index As Integer) As Integer
        Return numbers(index)
    End Function

    Sub Main()
        Dim numbers As Integer() = {10, 20, 30}
        Console.WriteLine(ReadAt(numbers, 2))
        Try
            Console.WriteLine(ReadAt(numbers, 5))
        Catch failure As IndexOutOfRangeException
            Console.WriteLine("bounds error")
        End Try
    End Sub
End Module
