fn main {
  let magic : Bytes = b"PNG\x0A"
  let octets = [
    magic[0].to_int(),
    magic[1].to_int(),
    magic[2].to_int(),
    magic[3].to_int(),
  ]
  println("\{magic.length()} \{octets}")
}
