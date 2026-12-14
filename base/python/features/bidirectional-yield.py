from collections.abc import Generator


def running_total(start: int) -> Generator[int, int | None, None]:
    total = start
    while True:
        delta = yield total
        if delta is not None:
            total += delta


stream = running_total(10)
print([next(stream), stream.send(5), stream.send(3)])
