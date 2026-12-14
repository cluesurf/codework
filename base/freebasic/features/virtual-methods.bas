Type Animal Extends Object
    Declare Virtual Function sound() As String
End Type
Function Animal.sound() As String
    Return "..."
End Function

Type Dog Extends Animal
    Declare Virtual Function sound() As String
End Type
Function Dog.sound() As String
    Return "woof"
End Function

Type Cat Extends Animal
    Declare Virtual Function sound() As String
End Type
Function Cat.sound() As String
    Return "meow"
End Function

Dim As Animal Ptr pets(0 To 1) = { New Dog, New Cat }
Print pets(0)->sound(), pets(1)->sound()
Delete pets(0): Delete pets(1)
