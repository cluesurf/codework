[indent=4]

def add_ten_locally (amount : int) : int
    amount = amount + 10
    return amount

init
    price : int = 50
    updated : int = add_ten_locally (price)
    print ("returned=%d price=%d", updated, price)
