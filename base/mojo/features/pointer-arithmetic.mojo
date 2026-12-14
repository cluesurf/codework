from std.memory import UnsafePointer
from std.sys import size_of


fn main():
    var ptr = UnsafePointer[Int].alloc(4)
    ptr[0] = 10
    ptr[1] = 20
    ptr[2] = 30
    ptr[3] = 40

    var third_value = (ptr + 2)[]
    var distance = (Int(ptr + 3) - Int(ptr)) // size_of[Int]()
    print(third_value, distance)
    ptr.free()
