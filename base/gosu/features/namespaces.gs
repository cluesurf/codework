package formats

// Packages create file-level namespaces; classes scope colliding names inside a module.
class Csv {
  static function format(fields : List<String>) : String {
    return fields.join(",")
  }
}

class Tsv {
  static function format(fields : List<String>) : String {
    return fields.join("\t")
  }
}

var row = {"a", "b"}
print(Csv.format(row))
print(Tsv.format(row))
