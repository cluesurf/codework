proc addPair[T](left, right: T): T =
  left + right

let intSum = addPair[int32](4'i32, 7'i32)
let floatSum = addPair[float64](1.5'f64, 3.0'f64)

echo intSum, " size=", sizeof(intSum)
echo floatSum, " size=", sizeof(floatSum)
