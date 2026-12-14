locals {
  is_ready  = true
  has_error = false
  can_run   = local.is_ready && !local.has_error # true
  failed    = !local.is_ready || local.has_error # false
}

output "flags" {
  value = {
    can_run = local.can_run
    failed  = local.failed
  }
}
