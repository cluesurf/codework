locals {
  nickname     = null
  empty_string = ""
  display_name = local.nickname != null ? local.nickname : "guest"
  keeps_empty  = local.empty_string != null ? local.empty_string : "guest"
}

output "names" {
  value = {
    from_null  = local.display_name # "guest"
    from_empty = local.keeps_empty  # ""
  }
}
