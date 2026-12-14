def addTenLocally(amount: Int32): Int32 =
    let updated = amount + 10;
    updated

def main(): Unit \ IO =
    let price = 50;
    let result = addTenLocally(price);
    println((result, price))
