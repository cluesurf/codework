let magic: binary = 0x[50 4E 47 0A]
let byte_count = ($magic | bytes length)
let octets = (
  0..<$byte_count
  | each {|index| $magic | bytes at $index..<($index + 1) | into int }
)

print $octets
print $byte_count
