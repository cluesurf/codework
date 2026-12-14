# cython: language_level=3

probe_count = 0


cpdef bint safe_divides(int divisor, int dividend):
    return divisor != 0 and dividend % divisor == 0


def probe_side_effect():
    global probe_count
    probe_count += 1
    return True


print(safe_divides(0, 10))
print(True or probe_side_effect(), probe_count)
