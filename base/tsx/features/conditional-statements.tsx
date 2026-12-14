export function recordSign(n: number, log: string[]): string[] {
  if (n > 0) {
    log.push("pos");
  } else if (n === 0) {
    log.push("zero");
  } else {
    log.push("neg");
  }
  return log;
}

console.log(recordSign(4, []));
console.log(recordSign(0, []));
console.log(recordSign(-9, []));
