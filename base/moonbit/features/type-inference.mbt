fn main {
  let nums = [1, 2, 3]
  let doubled = nums.map(fn(x) { x * 2 })
  let total = doubled.fold(init=0, fn(acc, x) { acc + x })
  println(total)
}
