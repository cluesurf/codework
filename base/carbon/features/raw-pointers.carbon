library "raw_pointers";

fn MutateThroughPointer() -> i32 {
  var count: i32 = 10;
  var pointer: i32* = &count;
  *pointer = 25;
  return count;
}
