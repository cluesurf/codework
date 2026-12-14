def addTenLocally(amount as int) as int:
    amount = amount + 10
    return amount

price = 50
updated = addTenLocally(price)
print("returned=$(updated), price=$(price)")  # returned=60, price=50

zeroPrice = 0
print("returned=$(addTenLocally(zeroPrice)), zeroPrice=$(zeroPrice)")  # returned=10, zeroPrice=0
