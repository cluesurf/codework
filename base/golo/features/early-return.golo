module demo.EarlyReturn

function firstEven = |nums| {
  foreach n in nums {
    if n % 2 == 0 {
      return n
    }
  }
  return -1
}

function main = |args| {
  println([firstEven(list[3, 5, 8, 10]), firstEven(list[1, 3, 5])])
}
