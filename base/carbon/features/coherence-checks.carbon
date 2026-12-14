library "coherence_checks";
import Cpp library "<string>";

interface Summarizable {
  fn Summarize[self: Self]() -> Cpp.std.string;
}

class Score {
  var points: i32;
}

impl Score as Summarizable {
  fn Summarize[self: Self]() -> Cpp.std.string {
    return Cpp.std.string("score: ") + Cpp.std.to_string(self.points);
  }
}

// Declaring a second `impl Score as Summarizable` is rejected at compile time
// because Carbon enforces unique coherent implementations.
fn ReadSummary() -> Cpp.std.string {
  let score: Score = {.points = 10};
  return score.Summarize();
}
