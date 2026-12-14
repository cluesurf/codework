module demo.ConditionalStatements

function recordSign = |n, log| {
  if n > 0 {
    log: add("pos")
  } else if n == 0 {
    log: add("zero")
  } else {
    log: add("neg")
  }
}

function main = |args| {
  let log = list[]
  recordSign(5, log)
  recordSign(0, log)
  recordSign(-3, log)
  println(log)
}
