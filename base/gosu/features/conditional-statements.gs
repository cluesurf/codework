uses java.util.ArrayList

function recordSign(n : int, log : List<String>) {
  if (n > 0) {
    log.add("pos")
  } else if (n == 0) {
    log.add("zero")
  } else {
    log.add("neg")
  }
}

var log = new ArrayList<String>()
recordSign(4, log)
recordSign(0, log)
recordSign(-9, log)
print(log)
