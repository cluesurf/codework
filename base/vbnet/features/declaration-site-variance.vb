Imports System

Public Class Animal
    Public Overridable ReadOnly Property Species As String = "animal"
End Class

Public Class Dog
    Inherits Animal
    Public Overrides ReadOnly Property Species As String = "dog"
End Class

Public Interface IProducer(Of Out T)
    Function Read() As T
End Interface

Public Interface IConsumer(Of In T)
    Sub Accept(value As T)
End Interface

Public Class DogProducer
    Implements IProducer(Of Dog)
    Public Function Read() As Dog Implements IProducer(Of Dog).Read
        Return New Dog()
    End Function
End Class

Public Class AnimalConsumer
    Implements IConsumer(Of Animal)
    Public Sub Accept(value As Animal) Implements IConsumer(Of Animal).Accept
        Console.WriteLine(value.Species)
    End Sub
End Class

Module Program
    Sub Main()
        Dim animalProducer As IProducer(Of Animal) = New DogProducer()
        Dim dogConsumer As IConsumer(Of Dog) = New AnimalConsumer()
        Console.WriteLine(animalProducer.Read().Species)
        dogConsumer.Accept(New Dog())
        ' Dim invalid As IProducer(Of Dog) = animalProducer ' BC30311: incompatible variance
    End Sub
End Module
