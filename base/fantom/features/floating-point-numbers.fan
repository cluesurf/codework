class FloatingPointNumbers {
  static Float circleArea(Float radius) {
    return Float.pi * radius * radius
  }

  static Void main() {
    echo(circleArea(2.5f))
    infinity := 1.0f / 0.0f
    notANumber := 0.0f / 0.0f
    echo("inf=${infinity == Float.posInf} isNaN=${notANumber.isNaN}")
  }
}
