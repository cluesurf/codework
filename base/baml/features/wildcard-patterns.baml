class Triple<T> {
  first: T
  second: T
  third: T
}

function middle<T>(triple: Triple<T>) -> T {
  let _ = triple.first;
  let _ = triple.third;
  triple.second
}

function main() -> void {
  log.info(middle(Triple { first: 1, second: 42, third: 9 }));
  log.info(middle(Triple { first: "a", second: "b", third: "c" }));
}
