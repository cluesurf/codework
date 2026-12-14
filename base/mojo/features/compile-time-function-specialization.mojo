fn power_fixed[exponent: Int](base: Int) -> Int:
    var result = 1
    comptime for _ in range(exponent):
        result *= base
    return result


fn main():
    print(power_fixed[3](4))
    print(power_fixed[5](2))
