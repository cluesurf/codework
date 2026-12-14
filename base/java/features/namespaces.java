import java.util.List;

// Packages provide file-level namespaces; static nested classes scope names within a file.
public class Namespaces {
    static final class Csv {
        static String format(List<String> items) {
            return String.join(",", items);
        }
    }

    static final class Tsv {
        static String format(List<String> items) {
            return String.join("\t", items);
        }
    }

    public static void main(String[] args) {
        List<String> row = List.of("a", "b");
        System.out.println(Csv.format(row));
        System.out.println(Tsv.format(row));
    }
}
