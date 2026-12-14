[indent=4]

def count_digits (n : int) : int
    digits : int = 0
    do
        n /= 10
        digits += 1
    while n > 0
    return digits

init
    print ("digits(0)=%d digits(420)=%d", count_digits (0), count_digits (420))
