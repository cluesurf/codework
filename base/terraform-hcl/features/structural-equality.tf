locals {
  first  = { label = "a", items = [1, 2] }
  second = { label = "a", items = [1, 2] }
  equal  = local.first == local.second
}

output "equal" {
  value = local.equal # true
}
