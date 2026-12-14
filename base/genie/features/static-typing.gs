[indent=4]

def line_total (unit_price : int, quantity : int) : int
    return unit_price * quantity

init
    total : int = line_total (15, 3)
    print ("%d", total)
