library "adjustable_delimiters";
import Cpp library "<string>";

fn ReadQuoted() -> (Cpp.std.string, i64) {
  let quoted: String = ##"she said "it's #ok#""##;
  let text: Cpp.std.string = Cpp.std.string(quoted);
  return (text, text.size() as i64);
}
