provider "aws" {
  region = "us-east-1"

  default_tags {
    tags = {
      Project     = "login-demo"
      Environment = "staging"
      ManagedBy   = "terraform"
    }
  }
}
