output "aws_vpc_id" {
  description = "ID of the AWS VPC"
  value       = module.aws_vpc.vpc_id
  sensitive   = false
}

output "aws_subnet_ids" {
  description = "IDs of the AWS subnets"
  value       = module.aws_vpc.subnet_ids
  sensitive   = false
}

output "azure_resource_group_name" {
  description = "Name of the Azure resource group"
  value       = module.azure_rg.resource_group_name
  sensitive   = false
}

output "azure_vnet_id" {
  description = "ID of the Azure virtual network"
  value       = module.azure_vnet.vnet_id
  sensitive   = false
}
