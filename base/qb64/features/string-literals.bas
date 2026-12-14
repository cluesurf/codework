Option _Explicit

Dim greeting As String
greeting = "Hello, " + Chr$(34) + "world" + Chr$(34) + Chr$(10)

Print Len(greeting)
Print Asc(Right$(greeting, 1))
Print greeting;
End
