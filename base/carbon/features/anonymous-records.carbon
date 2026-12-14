library "anonymous_records";
import Cpp library "<string>";

fn FormatSummary(entry: {.name: Cpp.std.string, .score: i32}) -> Cpp.std.string {
  return entry.name + ": " + Cpp.std.to_string(entry.score);
}

fn VerifyAnonymousRecord() -> Cpp.std.string {
  let inline_entry: auto = {.name = Cpp.std.string("Ada"), .score = 95};
  return FormatSummary(inline_entry);
}
