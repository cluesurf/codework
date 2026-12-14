public class OverloadResolution {
    static String describe(int value) {
        return "int: " + value;
    }

    static String describe(String value) {
        return "text: " + value;
    }

    static String describe(int first, int second) {
        return "pair: " + (first + second);
    }

    public static void main(String[] args) {
        System.out.println(describe(7));
        System.out.println(describe("ok"));
        System.out.println(describe(3, 4));
    }
}
