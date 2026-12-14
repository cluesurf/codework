# booc emits CIL bytecode that the CLR/Mono JIT compiles to native machine code at runtime.
def sumStep(limit as int) as long:
    total as long = 0
    for value in range(1, limit + 1):
        total += value
    return total

# Warm up the hot loop so the runtime JIT compiles it to native machine code.
warmup = sumStep(1000)
assert warmup == 500500

print(sumStep(100000))  # 5000050000
