Dim isReady, hasError
isReady = True
hasError = False
WScript.Echo (isReady And Not hasError) ' True
WScript.Echo (Not isReady Or hasError)  ' False
WScript.Echo (VarType(True) = vbBoolean) & ", " & (VarType(1) = vbBoolean)
