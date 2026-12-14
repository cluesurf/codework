// Uses the official `moonbitlang/async` structured concurrency library.
async fn scoped_sum() -> Int {
  let mut left = 0
  let mut right = 0
  @async.with_task_group(fn(group) {
    group.spawn_bg(fn() { left = 2 * 21 })
    group.spawn_bg(fn() { right = 1 + 1 })
  })
  left + right
}

async fn main {
  println(scoped_sum())
}
