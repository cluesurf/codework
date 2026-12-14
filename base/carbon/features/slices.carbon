library "slices";
import Cpp library "<span>";

fn SumMiddleSlice() -> i32 {
  var items: array(i32, 5) = (10, 20, 30, 40, 50);
  let full_span: Cpp.std.span(i32) = Cpp.std.span(i32)(&items[0], 5);
  let middle: Cpp.std.span(i32) = full_span.subspan(1, 3);
  var total: i32 = 0;
  var index: i64 = 0;
  while (index < 3) {
    total += middle[index];
    index += 1;
  }
  return total;
}
