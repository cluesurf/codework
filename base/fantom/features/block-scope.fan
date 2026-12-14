class BlockScope {
  static const Int total := 10

  static Int[] blockScopeDemo() {
    innerTotal := 0
    if (true) {
      total := 25
      innerTotal = total
    }
    return [innerTotal, total]
  }

  static Void main() {
    echo(blockScopeDemo())
  }
}
