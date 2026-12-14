Imports System
Imports System.Globalization

Module Program
    Function DescribeAny(value As Object) As String
        If TypeOf value Is Boolean Then
            Return If(DirectCast(value, Boolean), "true", "false")
        End If
        Return Convert.ToString(value, CultureInfo.InvariantCulture)
    End Function

    Sub Main()
        Console.WriteLine(DescribeAny(42))
        Console.WriteLine(DescribeAny("ok"))
        Console.WriteLine(DescribeAny(True))
    End Sub
End Module
