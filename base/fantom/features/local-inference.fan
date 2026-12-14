class LocalInference {
  static Int summarize() {
    count := 42
    scores := [1.5f, 2.5f]
    return count + scores.size
  }

  static Void main() {
    echo(summarize())
  }
}
