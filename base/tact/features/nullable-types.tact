fun findNick(id: Int): String? {
    if (id == 1) {
        return "ada";
    }
    return null;
}

fun nickLength(id: Int): Int {
    let nick: String? = findNick(id);
    if (nick == null) {
        return 0;
    }
    return nick!!.asSlice().bits() / 8;
}
