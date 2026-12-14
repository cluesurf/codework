fun addTenLocally(amount: Int): Int {
    amount = amount + 10;
    return amount;
}

fun checkPrice(): Bool {
    let price: Int = 50;
    let returned: Int = addTenLocally(price);
    return returned == 60 && price == 50;
}
