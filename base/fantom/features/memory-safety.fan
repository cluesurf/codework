// Safe read-only list view before mutating the owned list
class MemorySafety {
  static Int sumSlice(Int[] view) {
    total := 0
    view.each |Int value| { total += value }
    return total
  }

  static Void main() {
    items := [2, 4, 6]
    total := sumSlice(items.ro)
    items.add(8)
    echo("sum=${total} len=${items.size}")
  }
}
