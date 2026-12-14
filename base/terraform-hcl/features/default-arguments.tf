variable "name" {
  type = string
}

variable "punctuation" {
  type    = string
  default = "!"
}

output "greeting" {
  value = "Hello, ${var.name}${var.punctuation}"
}
# Omitting punctuation uses "!"; passing punctuation = "?" overrides it
