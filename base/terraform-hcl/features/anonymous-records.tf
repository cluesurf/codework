locals {
  entry   = { name = "Ada", score = 95 }
  summary = "${local.entry.name}: ${local.entry.score}"
}

output "summary" {
  value = local.summary # "Ada: 95"
}
