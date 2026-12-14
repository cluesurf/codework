10 => int base;

fun int addBase(int x) {
    return x + base;
}

fun int caller() {
    100 => int base;
    return addBase(5);
}

<<< caller() >>>; // 15
