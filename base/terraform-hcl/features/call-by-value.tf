locals {
  price = 50
}

module "add_ten" {
  source = "./modules/add-ten"
  amount = local.price
}

output "prices" {
  value = {
    returned = module.add_ten.result # 60
    original = local.price           # remains 50
  }
}
