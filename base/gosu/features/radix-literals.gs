var binary = 0b101010
var hex = 0x2A
// Gosu provides binary and hexadecimal literals; octal uses radix-8 parsing.
var octal = Integer.parseInt("52", 8)

print(binary == 42 && octal == 42 && hex == 42)
print("${binary}, ${octal}, ${hex}")
