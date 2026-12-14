let recordSign = (n: num, log: MutArray<str>) => {
  if n > 0 {
    log.push("pos");
  } elif n == 0 {
    log.push("zero");
  } else {
    log.push("neg");
  }
};

let log = MutArray<str>[];
recordSign(4, log);
recordSign(0, log);
recordSign(-3, log);
assert(log.join(",") == "pos,zero,neg");
