from std.sys._assembly import inlined_assembly


fn add_asm(a: UInt64, b: UInt64) -> UInt64:
    return inlined_assembly[
        "add $0, $1, $2",
        UInt64,
        constraints="=r,r,r",
        has_side_effect=False,
    ](a, b)


fn main():
    print(add_asm(19, 23))
