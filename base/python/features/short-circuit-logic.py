probe_count = 0


def safe_divides(divisor: int, dividend: int) -> bool:
    return divisor != 0 and dividend % divisor == 0


def probe_side_effect() -> bool:
    global probe_count
    probe_count += 1
    return True


print(safe_divides(0, 10))
print(True or probe_side_effect(), probe_count)
