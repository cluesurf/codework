locals {
  greeting = "Hello, \"world\"\n"
  chars    = length(local.greeting)
}

output "greeting" {
  value = local.greeting
}
