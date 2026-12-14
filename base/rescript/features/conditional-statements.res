let recordSign = (n: int, log: array<string>): unit => {
  if n > 0 {
    log->Array.push("pos")
  } else if n == 0 {
    log->Array.push("zero")
  } else {
    log->Array.push("neg")
  }
}

let entries: array<string> = []
recordSign(4, entries)
recordSign(0, entries)
recordSign(-9, entries)

assert(entries == ["pos", "zero", "neg"])
Console.log(entries)
