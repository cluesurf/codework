fn factorial(n: Int) -> Int:
    var result = 1
    for step in range(2, n + 1):
        result *= step
    return result


comptime FACT_6 = factorial(6)


fn main():
    print(FACT_6)
