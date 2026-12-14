func findCity(code : Text) : ?Text {
  switch (code) {
    case ("BKY") { ?"Berkeley" };
    case (_) { null };
  }
};

func cityOrUnknown(code : Text) : Text {
  switch (findCity(code)) {
    case (?city) { city };
    case (null) { "unknown" };
  }
};

assert (cityOrUnknown("BKY") == "Berkeley");
assert (cityOrUnknown("ZZZ") == "unknown");
