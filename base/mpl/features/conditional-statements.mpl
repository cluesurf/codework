fn record_sign(n: Int, log: &mut [String]) {
  if n > 0 {
    log.push("pos");
  } else if n == 0 {
    log.push("zero");
  } else {
    log.push("neg");
  }
}

let mut entries: [String] = [];
record_sign(4, &mut entries);
record_sign(0, &mut entries);
record_sign(-2, &mut entries);
