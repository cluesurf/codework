def add_one(x):
  return x + 1

def square(x):
  return x * x

def apply_all(fns, value):
  match fns:
    case List/Nil:
      return value
    case List/Cons:
      return apply_all(fns.tail, fns.head(value))

def main:
  ops = [add_one, square]
  return apply_all(ops, 3)
