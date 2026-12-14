Option _Explicit

' Built-in infix Mod operator used inside Divides%
Print (12 Mod 3 = 0)
Print Divides%(3, 12)
End

Function Divides% (a As Long, b As Long)
    Divides% = (b Mod a = 0)
End Function
