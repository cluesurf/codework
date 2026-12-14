from std.collections import InlineArray


fn sum_uninitialized_buffer() -> Int:
    var scratch = InlineArray[UInt8, 4](uninitialized=True)
    scratch[0] = 1
    scratch[1] = 2
    scratch[2] = 3
    scratch[3] = 4

    var total = 0
    for index in range(4):
        total += Int(scratch[index])
    return total


fn main():
    print(sum_uninitialized_buffer())
