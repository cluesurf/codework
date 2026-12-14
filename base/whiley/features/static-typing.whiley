function lineTotal(int unitPrice, int quantity) -> (int r)
ensures r == unitPrice * quantity:
    return unitPrice * quantity

public export method test():
    int total = lineTotal(15, 3)
    assume total == 45
