locals {
  tags = toset(["red", "blue", "red", "green"])
  size = length(local.tags) # 3
}

output "size" {
  value = local.size
}
