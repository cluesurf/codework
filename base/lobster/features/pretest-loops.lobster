// Pretest while loop checks n > 1 before every iteration
def halvings(n: int) -> int:
    var current = n
    var steps = 0
    while current > 1:
        current /= 2
        steps++
    return steps

assert halvings(1) == 0 and halvings(16) == 4
print([halvings(1), halvings(16)])
