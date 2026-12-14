module StaticTyping

int lineTotal(int unitPrice, int quantity) {
    return unitPrice * quantity;
}

int sampleOrder() = lineTotal(15, 3);
