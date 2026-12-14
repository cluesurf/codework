locals {
  nums   = [10, 20, 30]
  valid  = local.nums[2]
  oob    = try(local.nums[5], "index-out-of-bounds")
}

output "reads" {
  value = {
    valid = local.valid # 30
    oob   = local.oob   # "index-out-of-bounds"
  }
}
