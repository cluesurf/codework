class GradualTyping {
  static Obj loadRaw(Bool flag) {
    return flag ? 21 : "bad"
  }

  static Int doubleCount(Int n) {
    return n * 2
  }

  static Void main() {
    echo(doubleCount(loadRaw(true)))
    try {
      echo(doubleCount(loadRaw(false)))
    } catch (CastErr err) {
      echo("contract error: ${err.msg}")
    }
  }
}
