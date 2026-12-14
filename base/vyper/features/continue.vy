# pragma version ^0.4.0

@external
@pure
def sum_positives() -> int256:
    items: int256[5] = [3, -1, 4, -2, 5]
    total: int256 = 0
    for item: int256 in items:
        if item < 0:
            continue
        total += item
    return total
