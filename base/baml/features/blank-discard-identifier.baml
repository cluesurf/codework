class Pair<A, B> {
  first: A
  second: B
}

function secondValue<A, B>(pair: Pair<A, B>) -> B {
  let _ = pair.first;
  pair.second
}

function main() -> void {
  let nums = Pair { first: 10, second: 42 };
  let words = Pair { first: "skip", second: "keep" };
  log.info(secondValue(nums));
  log.info(secondValue(words));
}
