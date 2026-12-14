locals {
  scores = {
    ada = 95
    lin = 88
    sam = 91
  }
  updated = merge(local.scores, { lin = 92 })
}

output "lin_score" {
  value = local.updated["lin"] # 92
}
