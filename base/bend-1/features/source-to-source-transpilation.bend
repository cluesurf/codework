# Transpile to C or CUDA source: bend gen-c greet.bend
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
