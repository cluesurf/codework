import java.util.List;

// Packages provide compilation-unit namespaces; nested classes qualify local scopes.
class Namespaces {
    static final class Csv {
        //@ requires items != null;
        //@ pure
        static String format(List<String> items) {
            return String.join(",", items);
        }
    }

    static final class Tsv {
        //@ requires items != null;
        //@ pure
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
