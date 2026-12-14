function addTenLocally(int amount) -> (int r)
ensures r == amount + 10:
    amount = amount + 10
    return amount

public export method test():
    int price = 50
    int updated = addTenLocally(price)
    assume updated == 60
    assume price == 50
