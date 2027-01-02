# A module's outputs stop at its caller. These pass them on, so terraform
# output at the terminal still shows them.
output "vpc_id" {
  description = "The VPC every other layer is built in."
  value       = module.network.vpc_id
}

output "subnet_a_id" {
  description = "Public subnet in the first availability zone."
  value       = module.network.subnet_a_id
}

output "subnet_b_id" {
  description = "Public subnet in the second availability zone."
  value       = module.network.subnet_b_id
}

output "vpc_cidr" {
  description = "The VPC's IPv4 range."
  value       = module.network.vpc_cidr
}
