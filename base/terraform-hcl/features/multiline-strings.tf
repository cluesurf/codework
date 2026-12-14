locals {
  address = <<-EOT
    Line 1
    Line 2
  EOT
}

output "address" {
  value = local.address
}
