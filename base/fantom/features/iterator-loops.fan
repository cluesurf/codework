class IteratorLoops {
  static Int totalChars(Str[] words) {
    total := 0
    words.each |Str word| {
      total += word.size
    }
    return total
  }

  static Void main() {
    echo(totalChars(["ant", "bear", "cat"]))
    echo(totalChars(Str[,]))
  }
}
