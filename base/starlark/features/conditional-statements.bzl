def record_sign(n, log):
    if n > 0:
        log.append("pos")
    elif n == 0:
        log.append("zero")
    else:
        log.append("neg")

def run_demo():
    entries = []
    record_sign(4, entries)
    record_sign(0, entries)
    record_sign(-9, entries)
    return entries

print(run_demo())  # ["pos", "zero", "neg"]
