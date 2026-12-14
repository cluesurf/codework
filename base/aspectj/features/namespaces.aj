public class Namespaces {
    public static final class csv {
        public static String format(String[] fields) {
            return String.join(",", fields);
        }
    }

    public static final class tsv {
        public static String format(String[] fields) {
            return String.join("\t", fields);
        }
    }

    public static void main(String[] args) {
        String[] row = { "a", "b", "c" };
        System.out.println(csv.format(row));
        System.out.println(tsv.format(row));
    }
}
