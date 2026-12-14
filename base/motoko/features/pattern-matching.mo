func classifyScore(score : Nat) : Text {
  switch (score) {
    case (100) { "perfect" };
    case (value) {
      if (value >= 80) {
        "strong"
      } else if (value >= 60) {
        "passing"
      } else {
        "retry"
      }
    };
  }
};

assert (classifyScore(100) == "perfect");
assert (classifyScore(88) == "strong");
assert (classifyScore(65) == "passing");
assert (classifyScore(42) == "retry");
