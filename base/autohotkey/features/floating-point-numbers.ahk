#Requires AutoHotkey v2.0

CircleArea(radius) => 3.141592653589793 * radius * radius

area := CircleArea(2.5) ; ~19.634954084936208

; Inspect IEEE-754 Infinity and NaN bit patterns in a 64-bit double buffer.
buf := Buffer(8)
NumPut("Int64", 0x7FF0000000000000, buf)
inf := NumGet(buf, "Double")
NumPut("Int64", 0x7FF8000000000000, buf)
nan := NumGet(buf, "Double")
nanNotSelf := (nan != nan) ; true
