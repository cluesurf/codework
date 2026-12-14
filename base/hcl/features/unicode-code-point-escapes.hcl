locals {
  # \uXXXX decodes BMP code points; \UXXXXXXXX decodes astral code points
  badge = "\u03BB \U0001F680"
}

output "badge" {
  value = local.badge # "λ 🚀"
}
