def items = [10, 20, 30, 40, 50]
// subList returns a zero-copy view; items[1..<4] slices via Groovy's half-open range.
def view = items.subList(1, 4)
def slice = items[1..<4]

assert view == [20, 30, 40]
assert slice == [20, 30, 40]
assert view.sum() == 90
println view.sum()
