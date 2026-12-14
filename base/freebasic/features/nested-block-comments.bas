Function activeValue() As Integer
    /' Outer disabled computation
       /' Inner disabled expression: Return 10 + 20 '/
       Return 99
    '/
    Return 42
End Function

Print activeValue()
