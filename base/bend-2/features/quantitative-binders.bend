type FileHandle:
  case OpenHandle:
    path: String

type ClosedHandle:
  case Closed:
    path: String

def close_handle(handle: FileHandle) -> ClosedHandle:
  match handle:
    case OpenHandle{path}:
      Closed{path}

# `-tag` is erased (0), `handle` is linear (1), and `+label` is unrestricted.
def consume_with_tag(-tag: Type, handle: FileHandle, +label: String) -> String & ClosedHandle:
  (label ++ "-" ++ label, close_handle(handle))

def main() -> String & ClosedHandle:
  consume_with_tag(U64, OpenHandle{"app.log"}, "log")
