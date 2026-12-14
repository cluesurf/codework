// Flow-sensitive specialization resolves fixed exponents at compile time
def power_fixed(base: int, exponent: int) -> int:
    if exponent == 0:
        return 1
    elif exponent == 3:
        return base * base * base
    else:
        return base * power_fixed(base, exponent - 1)

let cubed = power_fixed(4, 3)
let fifth = power_fixed(2, 5)
assert cubed == 64 and fifth == 32
print([cubed, fifth])
