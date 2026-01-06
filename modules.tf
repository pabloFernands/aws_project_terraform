
module "network" {
  source           = "./modules/network"
  project_name_tag = var.project_name_tag
  vpc_cidr_block   = var.vpc_cidr_block
  tags             = local.tags
}

