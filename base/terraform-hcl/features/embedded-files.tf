locals {
  version = trimspace(file("${path.module}/version.txt"))
}

output "version" {
  value = local.version # "1.4.0"
}
