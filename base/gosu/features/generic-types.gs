function firstOrDefault<T>(items : List<T>, fallback : T) : T {
  if (items.Empty) {
    return fallback
  }
  return items[0]
}

print(firstOrDefault<Integer>({10, 20}, 0))
print(firstOrDefault<String>({}, "none"))
