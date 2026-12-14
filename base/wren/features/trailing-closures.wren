class Loop {
  static repeatTimes(count, action) {
    for (i in 0...count) {
      action.call(i)
    }
  }
}

var steps = []
Loop.repeatTimes(3) { |i| steps.add(i) }
System.print(steps)
