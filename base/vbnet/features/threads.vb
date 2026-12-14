Imports System
Imports System.Threading

Module Program
    Function ThreadedSum(left As Integer(), right As Integer()) As Integer
        Dim slots(1) As Integer
        Dim first As New Thread(Sub()
                                    Dim total As Integer = 0
                                    For Each value As Integer In left : total += value : Next
                                    slots(0) = total
                                End Sub)
        Dim second As New Thread(Sub()
                                     Dim total As Integer = 0
                                     For Each value As Integer In right : total += value : Next
                                     slots(1) = total
                                 End Sub)
        first.Start()
        second.Start()
        first.Join()
        second.Join()
        Return slots(0) + slots(1)
    End Function

    Sub Main()
        Console.WriteLine(ThreadedSum({1, 2, 3}, {4, 5, 6}))
    End Sub
End Module
