export function parityLabel(value: i32): string {
  switch (abs<i32>(value) % 2) {
    case 0:
      return "even";
    case 1:
      return "odd";
    default:
      return unreachable();
  }
}

assert(parityLabel(4) == "even");
assert(parityLabel(7) == "odd");
