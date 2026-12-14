import System

# Boo supports 0x hexadecimal literals natively and parses base-2/base-8 via Convert.
hexadecimal = 0x2A
binary = Convert.ToInt32("101010", 2)
octal = Convert.ToInt32("52", 8)

allEqual = (binary == octal) and (octal == hexadecimal) and (hexadecimal == 42)
print("$(binary), $(octal), $(hexadecimal), equal=$(allEqual)")
