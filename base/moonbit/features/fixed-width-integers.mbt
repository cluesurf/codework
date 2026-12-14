fn main {
  let small : Byte = 127
  let port : UInt16 = 65535
  let counter : Int64 = 1000000000000L
  // Guaranteed widths: Byte = 1 byte, UInt16 = 2 bytes, Int64 = 8 bytes.
  println("byte=\{small.to_int()} uint16=\{port} int64=\{counter}")
}
