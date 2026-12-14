export function recordSign(n: number, log: string[]): void {
  if (n > 0) {
    log.push("pos");
  } else if (n === 0) {
    log.push("zero");
  } else {
    log.push("neg");
  }
}

const log: string[] = [];
recordSign(4, log);
recordSign(0, log);
recordSign(-9, log);
console.log(log);
