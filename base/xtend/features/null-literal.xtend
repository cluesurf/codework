class NullLiteral {
    def static String displayName(String nickname) {
        if (nickname === null) "guest" else nickname
    }

    def static void main(String[] args) {
        val String nickname = null
        println(displayName(nickname)) // guest
        println(displayName(""))       // empty string is not null
        println(displayName("Ada"))    // Ada
    }
}
