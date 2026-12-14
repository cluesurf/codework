variable "name" {
  type    = string
  default = "Ada"
}

variable "unread_count" {
  type    = number
  default = 3
}

locals {
  status = "Hello, ${var.name} (${var.unread_count} unread)"
}

output "status" {
  value = local.status
}
