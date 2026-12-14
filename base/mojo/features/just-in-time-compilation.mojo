# Execute directly through Mojo's LLVM ORC JIT:
#   mojo run sum_step.mojo
fn sum_step(n: Int64) -> Int64:
    var total: Int64 = 0
    for step in range(1, n + 1):
        total += step
    return total


fn main():
    print(sum_step(100_000))
