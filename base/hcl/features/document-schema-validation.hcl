variable "invoice" {
  type = object({
    id    = string
    items = list(number)
  })

  validation {
    condition     = length(var.invoice.id) > 0 && length(var.invoice.items) >= 1
    error_message = "Invoice requires a non-empty string id and at least one numeric item."
  }
}

output "invoice_total" {
  value = sum(var.invoice.items)
}
