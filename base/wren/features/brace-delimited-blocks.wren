class Bounds {
  static clamp(value, low, high) {
    if (value < low) {
      return low
    }
    if (value > high) {
      return high
    }
    return value
  }
}

System.print(Bounds.clamp(15, 0, 10))
System.print(Bounds.clamp(-3, 0, 10))
System.print(Bounds.clamp(7, 0, 10))
