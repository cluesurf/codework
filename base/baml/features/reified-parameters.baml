// BAML persists generic type metadata at runtime so T can be matched directly.
function filterByType<T>(items: (int | string)[]) -> T[] {
  let matched: T[] = [];
  for (let item in items) {
    match (item) {
      let value: T => matched.push(value),
      _ => {},
    }
  }
  matched
}

function main() -> void {
  let mixed: (int | string)[] = [1, "red", 2, "blue"];
  log.info(filterByType<string>(mixed));
  log.info(filterByType<int>(mixed));
}
