fn safe_divides(divisor: Int, dividend: Int) -> Bool:
    return divisor != 0 and (dividend % divisor == 0)


fn probe_side_effect(mut probe_count: Int) -> Bool:
    probe_count += 1
    return True


fn main():
    var probe_count = 0
    print(safe_divides(0, 10))
    var outcome = True or probe_side_effect(probe_count)
    print(outcome, probe_count)
