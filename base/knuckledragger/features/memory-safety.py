def sum_view(slice_view: tuple[int, ...]) -> int:
    return sum(slice_view)


values = [10, 20, 30]
snapshot = tuple(values)
total = sum_view(snapshot)

values.append(40)
assert total == 60
assert sum(values) == 100
