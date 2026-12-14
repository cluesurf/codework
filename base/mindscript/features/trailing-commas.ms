let colors = [
  "red",
  "green",
  "blue",
]

let joinTwo = fun(
  first: Str,
  second: Str,
) -> Str do
  return(first + "-" + second)
end

print([len(colors), joinTwo(colors[0], colors[2])])
