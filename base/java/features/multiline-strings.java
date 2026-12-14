public class MultilineStrings {
    public static void main(String[] args) {
        String address = """
                Line 1
                Line 2
                """;
        System.out.println(address.lines().count());
    }
}
