Imports System
Imports System.Collections.Generic
Imports System.Linq

Public Class Animal
    Public Overridable Function Sound() As String
        Return "silent"
    End Function
End Class

Public Class Dog
    Inherits Animal
    Public Overrides Function Sound() As String
        Return "woof"
    End Function
End Class

Public Class Cat
    Inherits Animal
    Public Overrides Function Sound() As String
        Return "meow"
    End Function
End Class

Module Program
    Sub Main()
        Dim animals As New List(Of Animal) From {New Dog(), New Cat()}
        Dim sounds As String() = animals.Select(Function(animal) animal.Sound()).ToArray()
        Console.WriteLine(String.Join(", ", sounds))
    End Sub
End Module
