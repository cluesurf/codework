class DynamicTyping {
  static Int[] dynamicSequence() {
    Obj slot := 10
    Int sum := slot->plus(5)
    slot = "ten"
    Int length := slot->size
    return [sum, length]
  }

  static Void main() {
    echo(dynamicSequence())
  }
}
