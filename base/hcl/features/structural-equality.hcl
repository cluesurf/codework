locals {
  left = {
    label    = "a"
    children = [1, 2]
  }
  right = {
    label    = "a"
    children = [1, 2]
  }
  are_equal = local.left == local.right
}

output "equal" {
  value = local.are_equal # true
}
