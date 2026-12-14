def add_ten_locally(amount):
    amount = amount + 10
    return amount

def run_demo():
    price = 50
    updated = add_ten_locally(price)
    return (updated, price)

print(run_demo())  # (60, 50)
