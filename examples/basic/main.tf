terraform {
  required_version = ">= 1.7.0"
}

module "elasticsan" {
  source = "../.."

  resource_group_name = "rg-example"
  location            = "eastus"
  tags = {
    environment = "dev"
  }

  elastic_sans  = {} # see README Inputs table for the per-entry schema
  volume_groups = {}
}
