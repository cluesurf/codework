# Evaluated directly by an HCL interpreter (e.g. `tofu console` or `hcl2json`)
locals {
  target  = "Ada"
  message = "Hello, ${local.target}!"
}

output "hello" {
  value = local.message # "Hello, Ada!"
}
