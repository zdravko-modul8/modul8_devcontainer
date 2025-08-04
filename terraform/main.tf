# AWS VPC Module
module "aws_vpc" {
  source = "./modules/aws/vpc"
  
  project_name = var.project_name
  environment  = var.environment
  region       = var.aws_region
  
  tags = var.tags
}

# Azure Resource Group Module
module "azure_rg" {
  source = "./modules/azure/resource_group"
  
  project_name = var.project_name
  environment  = var.environment
  location     = var.azure_location
  
  tags = var.tags
}

# Azure Virtual Network Module
module "azure_vnet" {
  source = "./modules/azure/vnet"
  
  project_name        = var.project_name
  environment         = var.environment
  location            = var.azure_location
  resource_group_name = module.azure_rg.resource_group_name
  
  tags = var.tags
}
