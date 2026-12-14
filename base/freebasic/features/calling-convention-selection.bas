Function addIntegers Cdecl (ByVal a As Long, ByVal b As Long) As Long
    Return a + b
End Function

Function invokeAbi(ByVal fn As Function Cdecl (ByVal As Long, ByVal As Long) As Long) As Long
    Return fn(19, 23)
End Function

Print invokeAbi(@addIntegers)
