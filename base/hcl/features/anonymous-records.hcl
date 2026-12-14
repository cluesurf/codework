locals {
  # Inline structural object value without a named type declaration
  entry = {
    name  = "Ada"
    score = 95
  }
  summary = "${local.entry.name}: ${local.entry.score}"
}

output "summary" {
  value = local.summary # "Ada: 95"
}
