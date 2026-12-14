class CheckedDowncasts {
    /*@ public normal_behavior
      @   ensures value instanceof String ==> \result == ((String) value).length();
      @   ensures !(value instanceof String) ==> \result == -1;
      @   pure
      @*/
    static int stringLengthOrMinusOne(/*@ nullable @*/ Object value) {
        if (value instanceof String) {
            String text = (String) value;
            return text.length();
        }
        return -1;
    }

    public static void main(String[] args) {
        System.out.println(stringLengthOrMinusOne("hello") + " " + stringLengthOrMinusOne(42));
    }
}
