// `library` is recognized as a keyword in the declaration header,
// while remaining usable as an ordinary identifier inside functions.
library "contextual_keywords";

fn ContextualDemo(value: i32) -> i32 {
  let library: i32 = value * 2;
  return library;
}
