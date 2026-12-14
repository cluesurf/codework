#version 460 core

int addTenLocally(in int amount) {
    amount = amount + 10;
    return amount;
}

ivec2 inspectCallByValue() {
    int price = 50;
    int updated = addTenLocally(price);
    return ivec2(updated, price); // (60, 50)
}
