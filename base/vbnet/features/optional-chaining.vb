Imports System

Public Class Profile
    Public Property City As String
End Class

Public Class UserAccount
    Public Property Profile As Profile
End Class

Module Program
    Function CityOf(user As UserAccount) As String
        Return If(user?.Profile?.City, "unknown")
    End Function

    Sub Main()
        Dim present As New UserAccount With {.Profile = New Profile With {.City = "Berkeley"}}
        Dim empty As New UserAccount()
        Console.WriteLine(CityOf(present))
        Console.WriteLine(CityOf(empty))
    End Sub
End Module
