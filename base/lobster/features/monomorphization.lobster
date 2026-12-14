// Compile-time specialization generates distinct unboxed code per type
def add_pair<T>(left: T, right: T) -> T:
    return left + right

let int_sum = add_pair(5, 6)
let float_sum = add_pair(1.5, 3.0)
assert int_sum == 11 and float_sum == 4.5
print([string(int_sum), string(float_sum)])
