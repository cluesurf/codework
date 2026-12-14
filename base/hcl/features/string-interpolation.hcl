locals {
  name         = "Ada"
  unread_count = 3
  status       = "Hello, ${local.name} (${local.unread_count} unread)"
}

output "status" {
  value = local.status # "Hello, Ada (3 unread)"
}
