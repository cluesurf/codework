def concat(left, right):
  fold left:
    case String/Nil:
      return right
    case String/Cons:
      return String/Cons(left.head, left.tail)

def format_tag(prefix, text):
  return concat(prefix, text)

def main:
  info_log = lambda text: format_tag("[info] ", text)
  return info_log("ready")
