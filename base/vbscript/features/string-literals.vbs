Dim greeting
greeting = "Hello, ""world""" & vbLf
WScript.Echo Len(greeting)
WScript.Echo (Right(greeting, 1) = vbLf)
