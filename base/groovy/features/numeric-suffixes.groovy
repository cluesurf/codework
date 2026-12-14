byte small = 255 as byte
def wide = 1000L
def ratio = 0.5F
def exact = 100G

assert wide instanceof Long
assert ratio instanceof Float
assert exact instanceof BigInteger
assert Byte.BYTES == 1 && Long.BYTES == 8 && Float.BYTES == 4
println([Byte.BYTES, Long.BYTES, Float.BYTES, small & 0xFF, wide, ratio])
