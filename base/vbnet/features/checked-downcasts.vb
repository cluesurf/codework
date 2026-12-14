Imports System

Module Program
    Function StringLengthOrMinusOne(value As Object) As Integer
        Dim text As String = TryCast(value, String)
        Return If(text IsNot Nothing, text.Length, -1)
    End Function

    Sub Main()
        Console.WriteLine(StringLengthOrMinusOne("hello"))
        Console.WriteLine(StringLengthOrMinusOne(42))
    End Sub
End Module
