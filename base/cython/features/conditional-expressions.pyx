# cython: language_level=3

cpdef str classify(int temperature):
    cdef str tier = "hot" if temperature >= 30 else ("mild" if temperature >= 15 else "cold")
    return tier


for sample in (32, 20, 5):
    print(f"{sample} -> {classify(sample)}")
