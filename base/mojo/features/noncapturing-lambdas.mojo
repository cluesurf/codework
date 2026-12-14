fn run_noncapturing() -> Int:
    var bonus = 5
    _ = bonus

    fn double_value(value: Int) -> Int:
        return value * 2

    var operation: fn(Int) thin -> Int = double_value
    # A function capturing `bonus` cannot bind to a non-capturing `thin` function pointer.
    return operation(7)


fn main():
    print(run_noncapturing())
