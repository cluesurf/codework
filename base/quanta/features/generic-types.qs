contract GenericHelper {
  fn firstOrDefault<T>(items: [T], fallback: T) -> T {
    if items.len() == 0 {
      return fallback;
    }
    return items[0];
  }

  entry check_generics() {
    let firstNum: i64 = firstOrDefault<i64>([10, 20], 0);
    let firstTag: string = firstOrDefault<string>([], "none");
    guard firstNum == 10;
    guard firstTag == "none";
  }
}
