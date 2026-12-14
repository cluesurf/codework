[indent=4]

init
    count : int = 10
    ptr : int* = &count
    *ptr = 25
    print ("%d", count)
