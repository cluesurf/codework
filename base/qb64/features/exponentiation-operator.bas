Option _Explicit

' Explicit right-associative grouping vs QB64 default left-to-right ^
Print 2 ^ (3 ^ 2)
Print 2 ^ 3 ^ 2
' Unary minus binds looser than ^, so -2 ^ 2 equals -(2 ^ 2)
Print -2 ^ 2
End
