[indent=4]

def first_even (nums : array of int) : int
    for n in nums
        if n % 2 == 0
            return n
    return -1

init
    print ("%d", first_even ({3, 7, 8, 10}))
    print ("%d", first_even ({1, 5, 9}))
