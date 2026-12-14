# cython: language_level=3

cpdef str classify_sign(int value):
    if value > 0:
        return "positive"
    elif value == 0:
        return "zero"
    else:
        return "negative"


for sample in (5, 0, -2):
    print(f"{sample} -> {classify_sign(sample)}")
