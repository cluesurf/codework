library "conditional_statements";
import Cpp library "<string>";
import Cpp library "<vector>";

fn RecordSign(value: i32, log: Cpp.std.vector(Cpp.std.string)*) {
  if (value > 0) {
    log->push_back(Cpp.std.string("pos"));
  } else if (value == 0) {
    log->push_back(Cpp.std.string("zero"));
  } else {
    log->push_back(Cpp.std.string("neg"));
  }
}

fn VerifyConditionalStatements() -> Cpp.std.vector(Cpp.std.string) {
  var log: Cpp.std.vector(Cpp.std.string) = Cpp.std.vector(Cpp.std.string)();
  RecordSign(4, &log);
  RecordSign(0, &log);
  RecordSign(-9, &log);
  return log;
}
