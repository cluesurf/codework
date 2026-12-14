base = 10


def add_base(x: int) -> int:
    return x + base


def caller() -> int:
    base = 100
    return add_base(5)


assert caller() == 15
