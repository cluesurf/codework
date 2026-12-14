class ConditionalExpressions {
  static Str classify(Int temp) {
    tier := temp >= 30 ? "hot" : (temp >= 15 ? "mild" : "cold")
    return tier
  }

  static Void main() {
    echo(classify(32))
    echo(classify(20))
    echo(classify(5))
  }
}
