fun checkedAddU8(a: Int, b: Int): Int? {
    try {
        let sum: Int = a + b;
        require(sum >= 0 && sum <= 255, "uint8 overflow");
        return sum;
    } catch (err) {
        return null;
    }
}

fun verifyChecked(): Bool {
    return checkedAddU8(200, 50) == 250 && checkedAddU8(250, 10) == null;
}
