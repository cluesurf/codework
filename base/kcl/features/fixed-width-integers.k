# KCL `int` is signed 64-bit; schemas enforce exact fixed bit-width ranges.
schema Int8:
    value: int
    bytes: int = 1
    check:
        -128 <= value <= 127

schema UInt16:
    value: int
    bytes: int = 2
    check:
        0 <= value <= 65535

schema Int64:
    value: int
    bytes: int = 8

small = Int8 { value = 127 }
port = UInt16 { value = 65535 }
counter = Int64 { value = 1000000000000 }
assert [small.bytes, port.bytes, counter.bytes] == [1, 2, 8]
