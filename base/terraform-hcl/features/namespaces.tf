module "csv" {
  source = "./modules/csv"
  fields = ["Ada", "1843"]
}

module "tsv" {
  source = "./modules/tsv"
  fields = ["Ada", "1843"]
}

output "formatted" {
  value = {
    csv = module.csv.formatted
    tsv = module.tsv.formatted
  }
}
