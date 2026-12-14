[indent=4]

def halvings (n : int) : int
    steps : int = 0
    while n > 1
        n /= 2
        steps += 1
    return steps

init
    print ("halvings(1)=%d halvings(8)=%d", halvings (1), halvings (8))
