class Printable extends string {
  Printable() { this = "doc" }
  string printLabel() { result = "label" }
}

class Serializable extends string {
  Serializable() { this = "doc" }
  string toBytes() { result = "[1, 2]" }
}

class Document extends Printable, Serializable {
  Document() { this = "doc" }
}

from Document d
select d.printLabel(), d.toBytes()
