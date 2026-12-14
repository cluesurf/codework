[indent=4]

def sum_pair (a : int, b : int) : int
    var left = a + 1
    var right = b + 1
    return left + right

init
    print ("%d", sum_pair (3, 4))
