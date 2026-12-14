def bool_not(x: Bool) -> Bool:
  match x:
    case True{}:
      False{}
    case False{}:
      True{}

def bool_and(a: Bool, b: Bool) -> Bool:
  match a:
    case True{}:
      b
    case False{}:
      False{}

def bool_or(a: Bool, b: Bool) -> Bool:
  match a:
    case True{}:
      True{}
    case False{}:
      b

def main() -> Bool & Bool:
  is_ready = True{}
  has_error = False{}
  # Integers such as `1` cannot be used where `Bool` is expected.
  (bool_and(is_ready, bool_not(has_error)), bool_or(bool_not(is_ready), has_error))
