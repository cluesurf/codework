class StaticTyping {
  static Int lineTotal(Int unitPrice, Int quantity) {
    return unitPrice * quantity
  }

  static Void main() {
    Int total := lineTotal(15, 3)
    echo(total)
  }
}
