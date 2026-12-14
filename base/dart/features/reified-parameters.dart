List<T> filterByType<T>(List<Object> items) {
  return [
    for (final item in items)
      if (item is T) item,
  ];
}

void main() {
  const mixed = <Object>[1, 'red', 2, 'blue'];
  print(filterByType<String>(mixed));
  print(filterByType<int>(mixed));
}
