fun lineTotal(unitPrice: Int, quantity: Int): Int {
    return unitPrice * quantity;
}

fun sampleOrder(): Int {
    return lineTotal(15, 3);
}
