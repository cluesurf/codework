func classify(temperature : Int) : Text {
  let tier : Text = if (temperature >= 30) {
    "hot"
  } else if (temperature >= 15) {
    "mild"
  } else {
    "cold"
  };
  tier
};

assert (classify(32) == "hot");
assert (classify(20) == "mild");
assert (classify(5) == "cold");
