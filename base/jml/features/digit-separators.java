class DigitSeparators {
    //@ ensures \result == true;
    //@ pure
    static boolean matchesMillion() {
        int oneMillion = 1_000_000;
        return oneMillion == 1000000;
    }

    public static void main(String[] args) {
        System.out.println(matchesMillion());
    }
}
