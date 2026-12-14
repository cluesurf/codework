library "tuples";

fn InspectPair() -> (String, i32) {
  let pair: (String, i32) = ("Ada", 1843);
  let first: String = pair.0;
  let second: i32 = pair.1;
  return (first, second);
}
