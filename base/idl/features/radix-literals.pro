COMPILE_OPT idl2

from_binary = 0b101010
from_octal = 0o52
from_hex = 0x2A

all_equal = (from_binary EQ 42L) && (from_octal EQ 42L) && (from_hex EQ 42L)
PRINT, from_binary, from_octal, from_hex, all_equal
END
