# cython: language_level=3

cpdef list record_sign(int value, list log):
    if value > 0:
        log.append("pos")
    elif value == 0:
        log.append("zero")
    else:
        log.append("neg")
    return log


for sample in (4, 0, -9):
    print(record_sign(sample, []))
