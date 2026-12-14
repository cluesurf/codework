class ContinueLoop {
  static Int sumPositive(Int[] items) {
    total := 0
    for (index := 0; index < items.size; index++) {
      if (items[index] < 0) continue
      total += items[index]
    }
    return total
  }

  static Void main() {
    echo(sumPositive([3, -1, 4, -2, 5]))
    echo(sumPositive([-5, -1]))
  }
}
