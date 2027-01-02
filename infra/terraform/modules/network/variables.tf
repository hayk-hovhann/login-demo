variable "network_name" {
  description = "Prefix for the Name tags of the resources this module creates."
  type        = string
}

variable "parameter_path" {
  description = "SSM Parameter Store path the module publishes its outputs under, one parameter per output."
  type        = string
}
