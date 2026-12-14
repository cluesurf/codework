locals {
  ports = {
    http  = 80
    https = 443
    ssh   = 22
  }
  https_port = local.ports["https"]
}

output "https_port" {
  value = local.https_port # 443
}
