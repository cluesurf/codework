import java.util.List;

public class IndentStripping {
    public static void main(String[] args) {
        String poem = """
                first
                  second
                """;
        List<String> lines = poem.lines().toList();
        System.out.println(lines + " startsFirst=" + poem.startsWith("first"));
    }
}
