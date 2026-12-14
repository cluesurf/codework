class CityName {
  var value: string;
}

proc findCity(code: string): owned CityName? {
  if code == "BKY" then return new owned CityName("Berkeley");
  return nil;
}

proc cityOrUnknown(code: string): string {
  const city = findCity(code);
  if city != nil {
    return city!.value;
  }
  return "unknown";
}

assert(cityOrUnknown("BKY") == "Berkeley");
assert(cityOrUnknown("ZZZ") == "unknown");
writeln(cityOrUnknown("BKY"), " ", cityOrUnknown("ZZZ"));
