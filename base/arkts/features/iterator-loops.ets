export function totalChars(words: string[]): number {
  let total: number = 0;
  for (const word of words) {
    total += word.length;
  }
  return total;
}

console.log(totalChars(["ant", "bear", "cat"]));
console.log(totalChars([]));
