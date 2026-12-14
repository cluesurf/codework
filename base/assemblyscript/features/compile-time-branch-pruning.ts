export function stringifyValue<T>(value: T): i32 {
  if (isString<T>()) {
    return value.length;
  }
  return <i32>(value + 1);
}

assert(stringifyValue<string>("hello") == 5);
assert(stringifyValue<i32>(10) == 11);
