function firstOrDefault<T>(items: T[], fallback: T) -> T {
  if (items.length() > 0) {
    return items[0];
  }
  fallback
}

function main() -> void {
  log.info(firstOrDefault([10, 20], 0));
  log.info(firstOrDefault([], "none"));
}
