library "block_scope";

fn BlockScopeDemo() -> (i32, i32) {
  let total: i32 = 10;
  var inner_total: i32 = 0;
  {
    let total: i32 = 25;
    inner_total = total;
  }
  return (inner_total, total);
}
