pub fun main()
  val from-binary = 0b101010
  val from-octal = 0o52
  val from-hex = 0x2A
  val all-equal = from-binary == 42 && from-octal == 42 && from-hex == 42
  println(all-equal)
