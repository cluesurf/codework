class Selector<T> {
  pub static firstOrDefault(items: Array<T>, fallback: T): T {
    if items.length == 0 {
      return fallback;
    }
    return items[0];
  }
}

let firstNum = Selector<num>.firstOrDefault([10, 20], 0);
let firstStr = Selector<str>.firstOrDefault([], "none");
assert(firstNum == 10);
assert(firstStr == "none");
