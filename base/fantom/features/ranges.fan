class Ranges {
  static Int sumEvenRange(Int start, Int stop, Int step) {
    bounds := start..stop
    total := 0
    bounds.each |Int value| {
      if ((value - start) % step == 0) total += value
    }
    return total
  }

  static Void main() {
    echo(sumEvenRange(2, 10, 2))
  }
}
