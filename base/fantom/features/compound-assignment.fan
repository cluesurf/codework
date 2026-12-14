class CompoundAssignment {
  static Void bumpSlot(Int[] counts, |->Int| getIndex) {
    counts[getIndex()] += 5
  }

  static Void main() {
    counts := [10, 20]
    callCounter := 0
    bumpSlot(counts) |->Int| {
      callCounter += 1
      return 1
    }
    echo("$counts calls=$callCounter")
  }
}
