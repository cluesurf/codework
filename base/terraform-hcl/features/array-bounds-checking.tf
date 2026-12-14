locals {
  nums       = [10, 20, 30]
  valid_item = local.nums[2] # 30
  oob_check  = try(local.nums[5], "out_of_bounds")
}

output "reads" {
  value = {
    valid = local.valid_item
    oob   = local.oob_check
  }
}
