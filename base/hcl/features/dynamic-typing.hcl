variable "slot" {
  type    = any
  default = 10
}

locals {
  numeric_step = var.slot + 5
  text_slot    = "ten"
  text_length  = length(local.text_slot)
}

output "dynamic" {
  value = {
    added  = local.numeric_step # 15
    length = local.text_length  # 3
  }
}
