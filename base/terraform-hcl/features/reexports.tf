# Facade module re-exporting clamped output from internal math module
variable "x" {
  type = number
}

module "math_internal" {
  source = "./modules/math-internal"
  x      = var.x
  low    = 0
  high   = 100
}

output "clamp" {
  value = module.math_internal.clamped
}
