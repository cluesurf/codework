# HCL2 numbers use 512-bit arbitrary-precision floating point internally
locals {
  one_seventh = 1 / 7
  pi_50       = 3.14159265358979323846264338327950288419716939937510
  total       = local.one_seventh + local.pi_50
}

output "precise" {
  value = local.total
}
