comptime base = 10


fn add_base(value: Int) -> Int:
    return value + base


fn call_with_shadowed_local() -> Int:
    var base = 100
    _ = base
    return add_base(5)


fn main():
    print(call_with_shadowed_local())
