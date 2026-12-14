var colors = [
  'red',
  'green',
  'blue',
]

func joinTwo(
  first string,
  second string,
) string => '${first}-${second}'

output palette string = joinTwo(colors[0], colors[2])
