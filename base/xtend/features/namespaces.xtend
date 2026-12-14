package formats

import java.util.List

class Csv {
    def static String format(List<String> fields) {
        fields.join(",")
    }
}

class Tsv {
    def static String format(List<String> fields) {
        fields.join("\t")
    }
}

class NamespacesDemo {
    def static void main(String[] args) {
        val row = #["a", "b"]
        println(Csv.format(row)) // a,b
        println(Tsv.format(row)) // a\tb
    }
}
