from std.sys import size_of


fn main():
    var first = Float16(1.5)
    var second = Float16(2.25)
    var quantized = Float16(1000.5)
    var brain_sum = BFloat16(1.5) + BFloat16(2.25)
    print(size_of[Float16](), first + second, quantized)
    print(size_of[BFloat16](), brain_sum)
