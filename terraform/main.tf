variable "client_name" {
  default = "cliente-demo"
}

variable "capacity_name" {
  default = "Trial-20261204T022827Z-VuuxQpkSWEmWck5T3HXJHQ"
}

data "fabric_capacity" "trial" {
  display_name = var.capacity_name
}

resource "fabric_workspace" "dev" {
  display_name = "${var.client_name}-dev"
  description  = "Dev workspace created by Terraform"
  capacity_id  = data.fabric_capacity.trial.id
}

resource "fabric_workspace" "prod" {
  display_name = "${var.client_name}-prod"
  description  = "Prod workspace created by Terraform"
  capacity_id  = data.fabric_capacity.trial.id
}