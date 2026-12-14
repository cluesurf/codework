' Compiled to C++ by QB64: qb64 -x greet.bas -o greet
Option _Explicit

Print Greet$("Ada")
End

Function Greet$ (personName As String)
    Greet$ = "Hello, " + personName + "!"
End Function
