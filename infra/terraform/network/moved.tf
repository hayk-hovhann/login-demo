# The resources were written directly in this config before the module existed.
# Each block tells Terraform that the old address and the new one are the same
# object; without them the plan destroys the VPC and builds another. Needed
# for one apply, then safe to remove.

moved {
  from = aws_vpc.main
  to   = module.network.aws_vpc.main
}

moved {
  from = aws_internet_gateway.main
  to   = module.network.aws_internet_gateway.main
}

moved {
  from = aws_subnet.a
  to   = module.network.aws_subnet.a
}

moved {
  from = aws_subnet.b
  to   = module.network.aws_subnet.b
}

moved {
  from = aws_route_table.public
  to   = module.network.aws_route_table.public
}

moved {
  from = aws_route.internet
  to   = module.network.aws_route.internet
}

moved {
  from = aws_route_table_association.a
  to   = module.network.aws_route_table_association.a
}

moved {
  from = aws_route_table_association.b
  to   = module.network.aws_route_table_association.b
}

# One block for all four parameters: it moves the whole for_each resource.
moved {
  from = aws_ssm_parameter.published
  to   = module.network.aws_ssm_parameter.published
}
