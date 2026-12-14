class VariableAssignment {
  static Int computeScore() {
    score := 10
    score = score + 15
    score = 40
    return score
  }

  static Void main() {
    echo(computeScore())
  }
}
