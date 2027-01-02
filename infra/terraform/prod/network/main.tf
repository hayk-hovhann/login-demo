# The production network. Both names are the ones the resources already carry,
# so moving them into the module changed nothing on AWS.
module "network" {
  source = "../../modules/network"

  network_name   = "login-demo-network"
  parameter_path = "/login-demo/network"
}
