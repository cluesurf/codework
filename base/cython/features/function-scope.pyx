# cython: language_level=3

cpdef object pick_label(bint flag):
    if flag:
        label = "ready"
    try:
        return label
    except UnboundLocalError:
        return None


print(pick_label(True))
print(pick_label(False))
