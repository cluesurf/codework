locals {
  greeting = "Hello, \"world\"\n"
  length   = length(local.greeting)
  ends_lf  = endswith(local.greeting, "\n")
}

output "greeting_check" {
  value = {
    text    = local.greeting
    length  = local.length
    ends_lf = local.ends_lf
  }
}
