module demo.ListComprehensions

function main = |args| {
  let squares = list[x * x foreach x in range(1, 11) when x % 2 == 0]
  println(squares)
}
