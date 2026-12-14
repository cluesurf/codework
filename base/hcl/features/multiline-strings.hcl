locals {
  address = <<EOF
Line 1
Line 2
EOF
}

output "address" {
  value = local.address
}
