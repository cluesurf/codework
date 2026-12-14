class Formatter {
  static describe(value) {
    if (value is Num) return "int: %(value)"
    if (value is String) return "text: %(value)"
    return "other: %(value)"
  }
  static describe(first, second) {
    return "pair: %(first + second)"
  }
}

System.print(Formatter.describe(7))
System.print(Formatter.describe("ada"))
System.print(Formatter.describe(3, 4))
