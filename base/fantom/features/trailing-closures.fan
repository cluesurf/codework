class TrailingClosures {
  static Int[] repeatTimes(Int count, |Int->Int| action) {
    results := Int[,]
    for (index := 0; index < count; index++) {
      results.add(action(index))
    }
    return results
  }

  static Void main() {
    steps := repeatTimes(3) |Int index -> Int| { index }
    doubled := repeatTimes(3) |Int index -> Int| { index * 2 }
    empty := repeatTimes(0) |Int index -> Int| { index }
    echo("$steps $doubled $empty")
  }
}
