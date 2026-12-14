# Without IO/Call, no filesystem, clock, or environment primitive is reachable.
def trim_leading_spaces(text):
  match text:
    case String/Nil:
      return String/Nil
    case String/Cons:
      if text.head == ' ':
        return trim_leading_spaces(text.tail)
      else:
        return String/Cons(text.head, text.tail)

def normalize_name(s):
  return trim_leading_spaces(s)

def main:
  return normalize_name(" Ada ")
