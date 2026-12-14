variable "numerator" {
  type    = number
  default = 10
}

variable "denominator" {
  type    = number
  default = 2
}

check "positive_denominator" {
  assert {
    condition     = var.denominator > 0
    error_message = "denominator must be positive."
  }
}

output "positive_ratio" {
  value = var.numerator / var.denominator
}
