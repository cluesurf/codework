def safe_divides(divisor, dividend):
    return divisor != 0 and (dividend % divisor == 0)

def run_demo():
    probe_count = [0]

    def probe_side_effect():
        probe_count[0] += 1
        return True

    divisible = safe_divides(0, 10)
    combined = True or probe_side_effect()
    return (divisible, combined, probe_count[0])

print(run_demo())  # (False, True, 0)
