public class VerbatimRawBlockLiterals {
    public static void main(String[] args) {
        String snippet = """
                {"path": "C:\\bin\\app"}
                {"raw": true}
                """;
        System.out.println(snippet.contains("C:\\bin\\app") + " " + snippet.contains("\"path\""));
    }
}
