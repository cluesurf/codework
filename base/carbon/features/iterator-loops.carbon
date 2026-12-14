library "iterator_loops";
import Cpp library "<string>";
import Cpp library "<vector>";

fn TotalCharacters(words: Cpp.std.vector(Cpp.std.string)) -> i64 {
  var total: i64 = 0;
  for (word: Cpp.std.string in words) {
    total += word.size() as i64;
  }
  return total;
}

fn VerifyIteratorLoop() -> i64 {
  var words: Cpp.std.vector(Cpp.std.string) = Cpp.std.vector(Cpp.std.string)();
  words.push_back(Cpp.std.string("ant"));
  words.push_back(Cpp.std.string("bear"));
  words.push_back(Cpp.std.string("cat"));
  return TotalCharacters(words);
}
