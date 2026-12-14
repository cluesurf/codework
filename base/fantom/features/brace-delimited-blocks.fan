class BraceDelimitedBlocks {
  static Int clamp(Int value, Int low, Int high) {
    if (value < low) {
      return low
    } else if (value > high) {
      return high
    } else {
      return value
    }
  }

  static Void main() {
    echo(clamp(15, 0, 10))
    echo(clamp(-3, 0, 10))
    echo(clamp(7, 0, 10))
  }
}
