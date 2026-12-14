class Describer {
  static function describe(value : int) : String {
    return "int: ${value}"
  }

  static function describe(value : String) : String {
    return "text: ${value}"
  }

  static function describe(first : int, second : int) : String {
    return "pair: ${first + second}"
  }
}

print(Describer.describe(42))
print(Describer.describe("hi"))
print(Describer.describe(3, 4))
