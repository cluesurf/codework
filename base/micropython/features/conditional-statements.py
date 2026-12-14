def record_sign(n, log):
    if n > 0:
        log.append("pos")
    elif n == 0:
        log.append("zero")
    else:
        log.append("neg")


for sample in (4, 0, -9):
    entries = []
    record_sign(sample, entries)
    print(sample, entries)
