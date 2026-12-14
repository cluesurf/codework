class ThreeClauseLoops {
  static Int sumPowersBelow(Int limit) {
    total := 0
    for (x := 1; x < limit; x *= 2) {
      total += x
    }
    return total
  }

  static Void main() {
    echo(sumPowersBelow(100))
    echo(sumPowersBelow(10))
  }
}
