byte small = 127
char port = 65535 as char
long counter = 1_000_000_000_000L

def sizes = [int8: Byte.BYTES, uint16: Character.BYTES, int64: Long.BYTES]
assert small == 127
assert (port as int) == 65535
assert counter == 1_000_000_000_000L
assert sizes == [int8: 1, uint16: 2, int64: 8]
