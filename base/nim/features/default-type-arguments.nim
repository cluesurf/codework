type
  Container[T = string] = object
    value: T

proc initContainer[T = string](value: T): Container[T] =
  Container[T](value: value)

let ready = initContainer("ready")
let count = initContainer[int](42)

echo ready.value
echo count.value
