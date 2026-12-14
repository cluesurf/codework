let colors = [
  "red",
  "green",
  "blue",
]
in
let join_two = fun { first, second, } =>
  "%{first}-%{second}"
in
{
  count = std.array.length colors,
  joined = join_two { first = "red", second = "blue", },
}
