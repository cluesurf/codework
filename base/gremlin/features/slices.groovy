def elements = [10, 20, 30, 40, 50]
def middle = elements.subList(1, 4)
int sum = middle.sum() as int

assert middle == [20, 30, 40]
assert sum == 90
