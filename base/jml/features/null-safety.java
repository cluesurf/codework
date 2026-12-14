class NullSafety {
    /*@ public normal_behavior
      @   requires code != null;
      @   ensures code.equals("BKY") ==> "Berkeley".equals(\result);
      @   pure
      @*/
    static /*@ nullable @*/ String findCity(/*@ non_null @*/ String code) {
        return "BKY".equals(code) ? "Berkeley" : null;
    }

    /*@ public normal_behavior
      @   requires code != null;
      @   ensures \result != null;
      @   pure
      @*/
    static /*@ non_null @*/ String cityOrUnknown(/*@ non_null @*/ String code) {
        /*@ nullable @*/ String found = findCity(code);
        return found != null ? found : "unknown";
    }

    public static void main(String[] args) {
        System.out.println(cityOrUnknown("BKY") + " " + cityOrUnknown("ZZZ"));
    }
}
