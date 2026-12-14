locals {
  scores = {
    ada = 95
    lin = 88
    sam = 91
  }
  updated   = merge(local.scores, { lin = 92 })
  lin_score = local.updated["lin"]
}

output "lin_score" {
  value = local.lin_score # 92
}
