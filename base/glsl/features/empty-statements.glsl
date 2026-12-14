#version 460 core

int sumNonZero(int items[5]) {
    int total = 0;
    for (int i = 0; i < 5; i++) {
        if (items[i] == 0) {
            ; // explicit empty statement
        } else {
            total += items[i];
        }
    }
    return total;
}
