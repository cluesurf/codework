T firstOrDefault<T>(List<T> items, T fallback) {
  return items.isEmpty ? fallback : items.first;
}

void main() {
  print(firstOrDefault([10, 20], 0));
  print(firstOrDefault(<String>[], 'none'));
}
