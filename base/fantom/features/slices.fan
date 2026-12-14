class Slices {
  static Void main() {
    items := [10, 20, 30, 40, 50]
    middle := items[1..<4]
    total := 0
    middle.each |Int value| { total += value }
    echo("$middle sum=$total")
  }
}
