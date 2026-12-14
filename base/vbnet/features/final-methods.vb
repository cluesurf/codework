Imports System

Public Class TokenIssuer
    ' Methods are non-overridable (final) by default in VB.NET.
    Public Function Algorithm() As String
        Return "SHA-256"
    End Function

    Public Overridable Function Label() As String
        Return "default"
    End Function
End Class

Public Class CustomIssuer
    Inherits TokenIssuer

    Public Overrides Function Label() As String
        Return "custom"
    End Function

    ' Public Overrides Function Algorithm() As String ' BC30284: cannot override non-overridable method.
End Class

Module Program
    Sub Main()
        Dim issuer As New CustomIssuer()
        Console.WriteLine($"{issuer.Algorithm()} ({issuer.Label()})")
    End Sub
End Module
