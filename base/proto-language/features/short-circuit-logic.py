probe_count = 0


def safe_divides(divisor: int, dividend: int) -> bool:
    return divisor != 0 and (dividend % divisor == 0)


def probe_side_effect() -> bool:
    global probe_count
    probe_count += 1
    return True


divides_zero = safe_divides(0, 10)
short_circuited = True or probe_side_effect()
assert divides_zero is False
assert short_circuited is True
assert probe_count == 0
print(divides_zero, short_circuited, probe_count)
