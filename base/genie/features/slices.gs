[indent=4]

init
    values : array of int = {10, 20, 30, 40, 50}
    slice : unowned array of int = values[1:4]
    total : int = 0
    for item in slice
        total += item
    print ("%d", total)
