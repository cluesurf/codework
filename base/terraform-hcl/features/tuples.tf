variable "author" {
  type    = tuple([string, number])
  default = ["Ada", 1843]
}

output "author" {
  value = {
    name = var.author[0]
    year = var.author[1]
  }
}
