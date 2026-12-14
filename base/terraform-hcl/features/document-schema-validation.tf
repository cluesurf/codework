variable "invoice" {
  type = object({
    id    = string
    items = list(number)
  })

  validation {
    condition     = length(var.invoice.id) > 0 && length(var.invoice.items) >= 1
    error_message = "Invoice requires a non-empty string id and at least one numeric item."
  }

  default = {
    id    = "INV-001"
    items = [12.5, 7.5]
  }
}
