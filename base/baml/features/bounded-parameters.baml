interface Ordered {
  function compare(self, other: Self) -> int
}

class Token {
  id: string
}

function largest<T extends Ordered>(first: T, second: T) -> T {
  if (first.compare(second) >= 0) {
    first
  } else {
    second
  }
}

function main() -> void {
  log.info(largest(7, 12));
  log.info(largest("apple", "pear"));
  // largest(Token { id: "a" }, Token { id: "b" }) fails: Token does not implement Ordered
}
