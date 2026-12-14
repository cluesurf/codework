class NullLiteral {
    /*@ public normal_behavior
      @   ensures nickname == null ==> \result.equals("guest");
      @   ensures nickname != null ==> \result.equals(nickname);
      @   pure
      @*/
    static String displayName(/*@ nullable @*/ String nickname) {
        return nickname == null ? "guest" : nickname;
    }

    public static void main(String[] args) {
        /*@ nullable @*/ String nickname = null;
        System.out.println(displayName(nickname) + " " + displayName("Ada"));
    }
}
