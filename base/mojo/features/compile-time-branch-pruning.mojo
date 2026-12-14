from std.sys.intrinsics import _type_is_eq


fn stringify_value[T: Copyable & Movable](value: T) -> Int:
    comptime if _type_is_eq[T, String]():
        return len(rebind[String](value))
    else:
        return rebind[Int](value) + 1


fn main():
    print(stringify_value(String("hello")))
    print(stringify_value(10))
