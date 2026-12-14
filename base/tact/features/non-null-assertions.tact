fun requireUpper(text: String?): String {
    let s: Slice = text!!.asSlice();
    let b: Builder = beginCell();
    while (s.bits() >= 8) {
        let ch: Int = s.loadUint(8);
        let up: Int = (ch >= 97 && ch <= 122) ? (ch - 32) : ch;
        b = b.storeUint(up, 8);
    }
    return b.asSlice().asString();
}

fun checkAssert(): String {
    return requireUpper("ada");
}
