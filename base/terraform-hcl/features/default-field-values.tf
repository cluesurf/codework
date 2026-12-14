variable "server_options" {
  type = object({
    host = optional(string, "localhost")
    port = optional(number, 8080)
    tls  = optional(bool, false)
  })
  default = {
    port = 9000
  }
}

output "options" {
  value = var.server_options
}
