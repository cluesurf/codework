class Exceptions {
    /*@ public behavior
      @   requires text != null;
      @   ensures \result > 0;
      @   signals_only IllegalArgumentException;
      @*/
    static int parsePositive(String text) {
        int parsed = Integer.parseInt(text);
        if (parsed <= 0) {
            throw new IllegalArgumentException("must be positive");
        }
        return parsed;
    }

    static int safePositive(String text) {
        try {
            return parsePositive(text);
        } catch (IllegalArgumentException error) {
            return 0;
        }
    }

    public static void main(String[] args) {
        System.out.println(safePositive("12") + " " + safePositive("-4"));
    }
}
