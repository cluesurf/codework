[indent=4]

delegate IntOp (x : int) : int

def add_one (x : int) : int
    return x + 1

def square (x : int) : int
    return x * x

init
    ops : array of IntOp = {add_one, square}
    value : int = 3
    for op in ops
        value = op (value)
    print ("%d", value)
