class NegativeIndexing {
  static Int[] tailPair(Int[] items) {
    return [items[-1], items[-2]]
  }

  static Void main() {
    echo(tailPair([10, 20, 30, 40, 50]))
  }
}
