from std.sys import size_of


fn main():
    var small: Int8 = 127
    var port: UInt16 = 65535
    var counter: Int64 = 1_000_000_000_000
    print(small, size_of[Int8]())
    print(port, size_of[UInt16]())
    print(counter, size_of[Int64]())
