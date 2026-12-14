locals {
  colors = [
    "red",
    "green",
    "blue",
  ]
  joined = join(
    "-",
    [
      "first",
      "second",
    ],
  )
}

output "result" {
  value = { colors = local.colors, joined = local.joined }
}
