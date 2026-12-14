type
  Addable = concept x, y
    x + y is typeof(x)
  EmptyTag = object

proc `+`(a, b: string): string =
  a & b

proc combine[T: Addable](left, right: T): T =
  left + right

echo combine(4, 9)
echo combine("hi", "!")
# combine(EmptyTag(), EmptyTag()) fails: constraint Addable not satisfied.
