variable "author" {
  type    = tuple([string, number])
  default = ["Ada", 1843]
}

locals {
  name = var.author[0]
  year = var.author[1]
}

output "pair" {
  value = "${local.name} (${local.year})"
}
