module LexicalScope

int base = 10;

int addBase(int x) = x + base;

int caller() {
    int base = 100;
    return addBase(5);
}
