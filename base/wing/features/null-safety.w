let findCity = (code: str): str? => {
  if code == "BKY" {
    return "Berkeley";
  }
  return nil;
};

let cityA = findCity("BKY") ?? "unknown";
let cityB = findCity("ZZZ") ?? "unknown";
assert(cityA == "Berkeley");
assert(cityB == "unknown");
