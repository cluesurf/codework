// Bounds-checked value array read before extending the owned buffer
function sumSlice(items: int[]) -> int {
  let total = 0;
  for (let value in items) {
    total += value;
  }
  return total;
}

function main() -> int {
  let numbers: int[] = [2, 4, 6];
  let total = sumSlice(numbers);
  numbers.push(8);
  return total + numbers.length();
}
