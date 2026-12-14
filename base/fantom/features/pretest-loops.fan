class PretestLoops {
  static Int halvings(Int n) {
    steps := 0
    current := n
    while (current > 1) {
      current /= 2
      steps += 1
    }
    return steps
  }

  static Void main() {
    echo(halvings(16))
    echo(halvings(1))
  }
}
