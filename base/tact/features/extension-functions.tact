extends fun words(self: String): Int {
    let s: Slice = self.asSlice();
    let count: Int = 0;
    let inWord: Bool = false;
    while (s.bits() >= 8) {
        let ch: Int = s.loadUint(8);
        if (ch == 32) {
            inWord = false;
        } else if (!inWord) {
            count += 1;
            inWord = true;
        }
    }
    return count;
}

fun testWords(): Int {
    return "alpha beta gamma".words();
}
