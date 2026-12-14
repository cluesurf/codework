locals {
  is_ready  = true
  has_error = false
  can_run   = local.is_ready && !local.has_error
  blocked   = !local.is_ready || local.has_error
  # Non-boolean integers like 1 fail type checks where bool is required
  strict_bool = tobool(true)
}

output "flags" {
  value = { can_run = local.can_run, blocked = local.blocked }
}
