def halvings(n: int) -> int:
    steps = 0
    while n > 1:
        n //= 2
        steps += 1
    return steps


assert halvings(16) == 4
assert halvings(1) == 0
print(halvings(16), halvings(1))
