locals {
  poem = <<-POEM
    first
      second
  POEM
}

output "poem" {
  value = local.poem
}
