fun powerOfTwo(exp: Int): Int {
    return 1 << exp;
}

fun factorial(n: Int): Int {
    let acc: Int = 1;
    let i: Int = 2;
    while (i <= n) {
        acc = acc * i;
        i += 1;
    }
    return acc;
}

fun bigNumbers(): Int {
    return powerOfTwo(100) + factorial(30);
}
