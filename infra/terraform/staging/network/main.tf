# The staging network: the same module as production, with its own names.
module "network" {
  source = "../../modules/network"

  network_name   = "login-demo-staging-network"
  parameter_path = "/login-demo/staging/network"
}
