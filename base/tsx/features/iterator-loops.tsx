export function totalChars(words: readonly string[]): number {
  let total = 0;
  for (const word of words) {
    total += word.length;
  }
  return total;
}

console.log(totalChars(["ant", "bear", "cat"]));
console.log(totalChars([]));
