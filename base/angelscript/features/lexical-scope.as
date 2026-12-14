int base = 10;

int addBase(int x) {
    return x + base;
}

int caller() {
    int base = 100;
    return addBase(5);
}

void main() {
    print(caller() + "\n");
}
