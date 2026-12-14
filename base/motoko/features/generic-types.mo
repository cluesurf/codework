func firstOrDefault<T>(items : [T], fallback : T) : T {
  if (items.size() > 0) {
    items[0]
  } else {
    fallback
  }
};

assert (firstOrDefault<Int>([10, 20], 0) == 10);
assert (firstOrDefault<Text>([], "none") == "none");
