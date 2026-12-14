def record_sign(number, log):
    if number > 0:
        log.append("pos")
    elif number == 0:
        log.append("zero")
    else:
        log.append("neg")


for sample, expected in ((4, ["pos"]), (0, ["zero"]), (-9, ["neg"])):
    entries = []
    record_sign(sample, entries)
    assert entries == expected
    print(sample, entries)
