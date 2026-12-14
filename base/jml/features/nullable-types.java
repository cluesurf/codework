class NullableTypes {
    /*@ public normal_behavior
      @   ensures id == 1 ==> "ada".equals(\result);
      @   ensures id != 1 ==> \result == null;
      @   pure
      @*/
    static /*@ nullable @*/ String findNick(int id) {
        return id == 1 ? "ada" : null;
    }

    //@ ensures \result >= 0;
    //@ pure
    static int nickLength(int id) {
        /*@ nullable @*/ String nick = findNick(id);
        return nick == null ? 0 : nick.length();
    }

    public static void main(String[] args) {
        System.out.println(nickLength(1) + " " + nickLength(9));
    }
}
