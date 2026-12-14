locals {
  radius      = 2.5
  circle_area = 3.141592653589793 * local.radius * local.radius
  # HCL traps division by zero cleanly instead of producing silent NaN/Infinity
  div_zero_ok = can(1.0 / 0.0)
  zero_div_ok = can(0.0 / 0.0)
}

output "float_checks" {
  value = {
    area        = local.circle_area # 19.634954084936208
    div_zero_ok = local.div_zero_ok # false
    zero_div_ok = local.zero_div_ok # false
  }
}
