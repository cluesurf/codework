const BASE: Int = 10;

fun addBase(x: Int): Int {
    return x + BASE;
}

fun caller(): Int {
    let localBase: Int = 100;
    return addBase(5) + (localBase * 0);
}
