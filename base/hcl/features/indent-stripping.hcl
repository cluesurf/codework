locals {
  # <<- strips the common leading indentation shared by all lines
  poem = <<-POEM
    first
      second
  POEM
}

output "poem" {
  value = local.poem
}
