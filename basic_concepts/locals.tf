locals {
  project     = "data-platform"
  environment = "dev"

  name = "${local.project}-${local.environment}"
}