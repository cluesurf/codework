locals {
  ok_result   = try(10 / 2, null) # 5
  fail_result = try(10 / 0, null) # null on division by zero
}

output "results" {
  value = {
    ok   = local.ok_result
    fail = local.fail_result
  }
}
