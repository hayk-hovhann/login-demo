# The network: one VPC, two public subnets, an internet gateway and the route
# between them. Called once per environment. No backend and no provider block
# here: both belong to the config that calls the module, which is what gives
# each environment its own state.
terraform {
  required_version = "~> 1.16"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}
