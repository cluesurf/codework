variable "a" {
  type    = number
  default = 10
}

variable "b" {
  type    = number
  default = 2
}

output "safe_div" {
  value = var.a / var.b

  precondition {
    condition     = var.b != 0
    error_message = "Divisor b must not be zero."
  }
}
