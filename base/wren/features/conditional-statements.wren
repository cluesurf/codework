var recordSign = Fn.new { |n, log|
  if (n > 0) {
    log.add("pos")
  } else if (n == 0) {
    log.add("zero")
  } else {
    log.add("neg")
  }
}

var log = []
recordSign.call(4, log)
recordSign.call(0, log)
recordSign.call(-3, log)
System.print(log)
