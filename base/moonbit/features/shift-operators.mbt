fn main {
  let left = 3 << 2
  let arith_right = -16 >> 2
  let logical_right = (-16).reinterpret_as_uint() >> 2
  println("left=\{left} arith=\{arith_right} logical=\{logical_right}")
}
