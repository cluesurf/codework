class CharacterLiterals {
    //@ ensures \result == (int) ch;
    //@ pure
    static int codePoint(char ch) {
        return ch;
    }

    public static void main(String[] args) {
        char letter = 'A';
        char omega = '\u03A9';
        //@ assert codePoint(letter) == 65 && codePoint(omega) == 937;
        System.out.println(codePoint(letter) + " " + codePoint(omega));
    }
}
