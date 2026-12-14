library "memory_safety";
import Cpp library "<span>";
import Cpp library "<vector>";

fn SumSpan(view: Cpp.std.span(i32)) -> i32 {
  var total: i32 = 0;
  var index: i64 = 0;
  while (index < (view.size() as i64)) {
    total += view[index];
    index += 1;
  }
  return total;
}

fn BorrowThenMutate() -> (i32, i64) {
  var values: Cpp.std.vector(i32) = Cpp.std.vector(i32)();
  values.push_back(2);
  values.push_back(4);
  values.push_back(6);
  let total: i32 = SumSpan(Cpp.std.span(i32)(values.data(), values.size()));
  // The span borrow ends before mutating the owned vector.
  values.push_back(8);
  return (total, values.size() as i64);
}
