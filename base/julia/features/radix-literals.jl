binary = 0b101010
octal = 0o52
hexadecimal = 0x2A

println("values -> ", (Int(binary), Int(octal), Int(hexadecimal)))
println("all equal 42 -> ", binary == octal == hexadecimal == 42)
