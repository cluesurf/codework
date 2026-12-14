from std.memory import UnsafePointer


fn main():
    var count = 10
    var ptr = UnsafePointer(to=count)
    ptr[] = 25
    print(count)
