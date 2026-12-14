func isWeekend(day : Text) : Bool {
  switch (day) {
    case ("Sat" | "Sun") { true };
    case (_) { false };
  }
};

assert (isWeekend("Sat"));
assert (isWeekend("Sun"));
assert (not isWeekend("Mon"));
