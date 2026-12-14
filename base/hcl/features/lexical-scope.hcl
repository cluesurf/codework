locals {
  base = 10
  # Local `base` is resolved lexically from this module scope
  add_base_5 = 5 + local.base
  # A shadowed loop variable `base = 100` does not alter `local.base`
  caller_check = [for base in [100] : {
    caller_local = base
    from_module  = 5 + local.base
  }][0]
}

output "lexical" {
  value = local.caller_check # { caller_local = 100, from_module = 15 }
}
