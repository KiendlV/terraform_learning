module "dev" {
  source = "./modules/environment"
  project     = "data-platform"
  environment = "dev"
}

module "prod" {
  source = "./modules/environment"
  project     = "data-platform"
  environment = "prod"
}

output "dev_environment" {
  value = module.dev.name
}

output "prod_environment" {
  value = module.prod.name
}