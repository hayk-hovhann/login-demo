# The staging network. The resources are in ../../modules/network; this config
# holds the state and the values. Permanent, like production's: it costs
# nothing at rest, and only the layers built inside it come and go.
terraform {
  required_version = "~> 1.16"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  # Same bucket as production, its own key: a plan here can't see or touch
  # production's resources.
  backend "s3" {
    bucket       = "login-demo-tfstate-583534901308"
    key          = "staging/network/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}
