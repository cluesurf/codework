class TypeInference {
  static Int doubledSum() {
    values := [1, 2, 3]
    doubled := values.map |n| { n * 2 }
    total := 0
    doubled.each |n| { total += n }
    return total
  }

  static Void main() {
    echo(doubledSum())
  }
}
