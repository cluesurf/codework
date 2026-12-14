// Packages define file-level namespaces; nested classes qualify names within one file.
public class Namespaces {
    static class csv {
        public static def format(fields: Rail[String]): String {
            var out = "";
            for (i in 0..(fields.size - 1)) {
                if (i > 0) out += ",";
                out += fields(i);
            }
            return out;
        }
    }

    static class tsv {
        public static def format(fields: Rail[String]): String {
            var out = "";
            for (i in 0..(fields.size - 1)) {
                if (i > 0) out += "\t";
                out += fields(i);
            }
            return out;
        }
    }

    public static def main(args: Rail[String]) {
        val row = ["a", "b"];
        Console.OUT.println(csv.format(row));
        Console.OUT.println(tsv.format(row));
    }
}
