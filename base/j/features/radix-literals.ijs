NB. Base-prefixed integers use <base>b<digits> with lowercase letters above base 10.
from_bin =: 2b101010
from_oct =: 8b52
from_hex =: 16b2a

ok =: (from_bin = 42) *. (from_oct = 42) *. (from_hex = 42)
equal_all =: (from_bin = from_oct) *. (from_oct = from_hex)
