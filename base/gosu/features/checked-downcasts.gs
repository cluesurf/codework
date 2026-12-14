function stringLengthOrMinusOne(value : Object) : int {
  if (value typeis String) {
    return value.length()
  }
  return -1
}

print(stringLengthOrMinusOne("hello"))
print(stringLengthOrMinusOne(42))
