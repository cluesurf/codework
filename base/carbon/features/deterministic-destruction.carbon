library "deterministic_destruction";
import Cpp library "<string>";
import Cpp library "<vector>";

class ScopeGuard {
  var name: Cpp.std.string;
  var log: Cpp.std.vector(Cpp.std.string)*;

  destroy [addr self: Self*] {
    self->log->push_back(Cpp.std.string("drop:") + self->name);
  }
}

fn RecordScopeExit() -> Cpp.std.vector(Cpp.std.string) {
  var log: Cpp.std.vector(Cpp.std.string) = Cpp.std.vector(Cpp.std.string)();
  {
    let outer: ScopeGuard = {.name = Cpp.std.string("outer"), .log = &log};
    {
      let inner: ScopeGuard = {.name = Cpp.std.string("inner"), .log = &log};
    }
  }
  return log;
}
