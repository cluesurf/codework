public class Shadowing {
    static final String value = "42";

    static int doubleParsed() {
        int value = Integer.parseInt(Shadowing.value);
        return new Object() {
            int doubled(int value) {
                return value * 2;
            }
        }.doubled(value);
    }

    public static void main(String[] args) {
        System.out.println(doubleParsed());
    }
}
