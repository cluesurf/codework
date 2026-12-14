from std.ffi import external_call, c_int


fn c_abs(value: Int32) -> Int32:
    return Int32(external_call["abs", c_int](c_int(value)))


fn main():
    print(c_abs(-42))
    print(c_abs(17))
