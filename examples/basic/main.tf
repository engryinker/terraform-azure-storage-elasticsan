terraform {
  required_version = ">= 1.7.0"
}

module "elasticsan" {
  source = "../.."

  resource_group_name = "rg-example"
  location            = "eastus"

  workload    = "example"
  env         = "dev"
  owner       = "cloud-ops@copeland.com"
  cost_center = "CC-7200"

  elastic_sans  = {} # see README Inputs table for the per-entry schema
  volume_groups = {}
}
