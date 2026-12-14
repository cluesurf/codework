export function countDigits(n: number): number {
  let remaining: number = Math.abs(Math.trunc(n));
  let digits: number = 0;
  do {
    digits += 1;
    remaining = Math.trunc(remaining / 10);
  } while (remaining > 0);
  return digits;
}

console.log(countDigits(0));
console.log(countDigits(4096));
