locals {
  colors = [
    "red",
    "green",
    "blue",
  ]

  joined = join(
    "-",
    [
      local.colors[0],
      local.colors[1],
    ],
  )
}
