export function recordSign(value: i32, log: Array<string>): void {
  if (value > 0) {
    log.push("pos");
  } else if (value == 0) {
    log.push("zero");
  } else {
    log.push("neg");
  }
}

const log = new Array<string>();
recordSign(4, log);
recordSign(0, log);
recordSign(-9, log);
assert(log[0] == "pos" && log[1] == "zero" && log[2] == "neg");
