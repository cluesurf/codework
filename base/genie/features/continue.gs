[indent=4]

init
    items : array of int = {3, -1, 4, -2, 5}
    total : int = 0
    for item in items
        if item < 0
            continue
        total += item
    print ("%d", total)
