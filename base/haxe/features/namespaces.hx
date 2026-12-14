// Separate modules use package namespaces such as `package csv;` and `package tsv;`.
class Csv {
    public static function format(fields:Array<String>):String {
        return fields.join(",");
    }
}

class Tsv {
    public static function format(fields:Array<String>):String {
        return fields.join("\t");
    }
}

class Main {
    static function main() {
        trace(Csv.format(["a", "b"]));
        trace(Tsv.format(["a", "b"]));
    }
}
