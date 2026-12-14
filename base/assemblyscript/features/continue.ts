export function sumPositive(items: Array<i32>): i32 {
  let total: i32 = 0;
  for (let index: i32 = 0; index < items.length; index++) {
    const item: i32 = items[index];
    if (item < 0) {
      continue;
    }
    total += item;
  }
  return total;
}

assert(sumPositive([3, -1, 4, -2, 5]) == 12);
assert(sumPositive([-5, -1]) == 0);
