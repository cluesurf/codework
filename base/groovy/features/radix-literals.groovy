int binary = 0b101010
int octal = 052
int hexadecimal = 0x2A

assert binary == 42
assert octal == 42
assert hexadecimal == 42
assert binary == octal && octal == hexadecimal
println([binary, octal, hexadecimal])
