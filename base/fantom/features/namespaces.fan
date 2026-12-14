// Fantom namespaces types by pod (e.g. csv::Formatter and tsv::Formatter).
class Csv {
  static Str format(Str[] fields) { return fields.join(",") }
}

class Tsv {
  static Str format(Str[] fields) { return fields.join("\t") }
}

class Namespaces {
  static Void main() {
    sys::Str[] row := ["a", "b"]
    echo(Csv.format(row))
    echo(Tsv.format(row))
  }
}
