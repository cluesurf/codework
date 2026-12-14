Imports System
Imports System.Runtime.InteropServices

Module NativeMath
    <DllImport("c", EntryPoint:="abs")>
    Public Function CAbs(value As Integer) As Integer
    End Function
End Module

Module Program
    Sub Main()
        Console.WriteLine(NativeMath.CAbs(-42))
        Console.WriteLine(NativeMath.CAbs(17))
    End Sub
End Module
