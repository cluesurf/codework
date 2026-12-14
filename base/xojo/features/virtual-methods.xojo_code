Class Animal
  Public Function Sound() As String
    Return "..."
  End Function
End Class

Class Dog Inherits Animal
  Public Function Sound() As String
    Return "woof"
  End Function
End Class

Class Cat Inherits Animal
  Public Function Sound() As String
    Return "meow"
  End Function
End Class

Function CollectSounds() As String()
  Var animals() As Animal = Array(New Dog, New Cat)
  Var sounds() As String
  For Each pet As Animal In animals
    sounds.Add(pet.Sound())
  Next
  Return sounds
End Function
