module "math_square" {
  source = "./modules/math/square"
  x      = 7
}

output "squared" {
  value = module.math_square.result # 49
}
