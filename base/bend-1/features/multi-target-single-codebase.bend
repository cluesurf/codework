# Run the same source on CPU (bend run-rs / bend run-c) or GPU (bend run-cu)
def concat(left, right):
  fold left:
    case String/Nil:
      return right
    case String/Cons:
      return String/Cons(left.head, left.tail)

def greet(name):
  return concat("Hello, ", concat(name, "!"))

def main:
  return greet("Ada")
