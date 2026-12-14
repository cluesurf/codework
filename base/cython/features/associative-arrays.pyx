# cython: language_level=3

cpdef int lookup_updated_score(str name):
    cdef dict scores = {"ada": 95, "lin": 88, "sam": 91}
    scores["lin"] = 92
    return scores[name]


print(lookup_updated_score("lin"))
print(lookup_updated_score("ada"))
