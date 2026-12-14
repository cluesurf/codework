Option Explicit

' Class module IGreeter.cls:
' Public Function Greet(ByVal Name As String) As String: End Function

' Class module FriendlyGreeter.cls:
Implements IGreeter

Private Function IGreeter_Greet(ByVal Name As String) As String
    IGreeter_Greet = "Hello, " & Name & "!"
End Function

' Caller:
' Dim G As IGreeter: Set G = New FriendlyGreeter
' Debug.Print G.Greet("Ada") ' Hello, Ada!
