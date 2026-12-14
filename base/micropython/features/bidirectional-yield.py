def running_total(start):
    total = start
    while True:
        delta = yield total
        if delta is None:
            break
        total += delta


stream = running_total(10)
print([next(stream), stream.send(5), stream.send(3)])

second = running_total(0)
print([next(second), second.send(-2), second.send(7)])
