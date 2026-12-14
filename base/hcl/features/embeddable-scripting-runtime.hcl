# Evaluated inside a host binary via the Go hcl/v2 library (hclsyntax + EvalContext)
script "multiply" {
  expression = 6 * 7
}

locals {
  result = 6 * 7
}

output "answer" {
  value = local.result # 42
}
