type
  Ordered = concept x, y
    (x < y) is bool
  Token = object

proc largest[T: Ordered](first, second: T): T =
  if first < second: second
  else: first

echo largest(7, 12)
echo largest("apple", "pear")
# largest(Token(), Token()) fails: Token does not satisfy Ordered.
