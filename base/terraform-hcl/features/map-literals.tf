locals {
  ports = {
    http  = 80
    https = 443
    ssh   = 22
  }
}

output "https_port" {
  value = local.ports["https"] # 443
}
