# cython: language_level=3

cpdef bint in_range(int score):
    return 0 < score <= 100


for score in (50, 0, 100):
    print(f"{score} -> {in_range(score)}")
