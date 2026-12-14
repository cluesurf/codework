import gleam/otp/task

pub fn scoped_sum() -> Int {
  // Tasks spawned with `task.async` are linked to the caller scope.
  let left = task.async(fn() { 2 * 21 })
  let right = task.async(fn() { 1 + 1 })
  task.await(left, 1000) + task.await(right, 1000)
}
