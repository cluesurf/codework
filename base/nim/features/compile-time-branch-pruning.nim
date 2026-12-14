proc stringifyValue[T](value: T): int =
  when T is string:
    value.len
  else:
    value + 1

echo stringifyValue("hello")
echo stringifyValue(10)
