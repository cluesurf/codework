proc `+`[T](p: ptr T, offset: int): ptr T =
  cast[ptr T](cast[uint](p) + uint(offset * sizeof(T)))

proc `-`[T](a, b: ptr T): int =
  int(cast[uint](a) - cast[uint](b)) div sizeof(T)

var values = [10, 20, 30, 40]
let basePtr = addr values[0]
let third = (basePtr + 2)[]
let distance = (basePtr + 3) - basePtr

echo third, " ", distance
