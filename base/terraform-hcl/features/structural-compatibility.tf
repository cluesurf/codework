variable "item" {
  type = object({
    label = string
  })
  default = {
    label = "Tea"
    price = 5
  }
}

output "label" {
  value = var.item.label # "Tea"
}
