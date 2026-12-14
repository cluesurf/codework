Imports System

Module Program
    Private ReadOnly base As Integer = 10

    Function AddBase(x As Integer) As Integer
        Return x + base
    End Function

    Function CallWithShadow() As Integer
        Dim base As Integer = 100
        Return AddBase(5)
    End Function

    Sub Main()
        Console.WriteLine(CallWithShadow())
    End Sub
End Module
