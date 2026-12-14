variable "x" {
  type    = number
  default = -7
}

resource "terraform_data" "abs_val" {
  input = abs(var.x)

  lifecycle {
    postcondition {
      condition     = self.output >= 0 && (self.output == var.x || self.output == -var.x)
      error_message = "Result must be nonnegative and equal x or -x."
    }
  }
}
