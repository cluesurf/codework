// Logical and/or skip the right operand once the outcome is known
var probe_count = 0

def safe_divides(divisor: int, dividend: int) -> bool:
    return divisor != 0 and (dividend % divisor == 0)

def probe_side_effect() -> bool:
    probe_count++
    return true

let divisible = safe_divides(0, 10)
let skipped = true or probe_side_effect()
assert not divisible and skipped and probe_count == 0
print(probe_count)
