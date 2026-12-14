def addOne = { int n -> n + 1 }
def square = { int n -> n * n }

def operations = [addOne, square]
int current = 3
operations.each { fn -> current = fn(current) }
assert current == 16
