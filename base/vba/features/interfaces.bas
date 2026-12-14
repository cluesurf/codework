' Class module IGreeter.cls: Public Function Greet(ByVal name As String) As String
' Class module FriendlyGreeter.cls:
Option Explicit
Implements IGreeter

Private Function IGreeter_Greet(ByVal name As String) As String
    IGreeter_Greet = "Hello, " & name & "!"
End Function

' Caller using interface reference:
Public Function RunGreeter() As String
    Dim greeter As IGreeter
    Set greeter = New FriendlyGreeter
    RunGreeter = greeter.Greet("Ada") ' "Hello, Ada!"
End Function
