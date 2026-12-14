variable "id" {
  type    = number
  default = 1
}

locals {
  nicks       = { "1" = "ada" }
  found_nick  = lookup(local.nicks, tostring(var.id), null)
  nick_length = local.found_nick != null ? length(local.found_nick) : 0
}

output "nick_length" {
  value = local.nick_length # 3 for id 1, 0 for id 9
}
