fun displayName(nickname: String?): String {
    if (nickname != null) {
        return nickname!!;
    }
    return "guest";
}

fun checkGuest(): String {
    let nickname: String? = null;
    return displayName(nickname);
}
