terraform {
  required_version = ">= 1.8, < 2.0"
  required_providers {
    fabric = {
      source  = "microsoft/fabric"
      version = "~> 1.12"
    }
  }
}

provider "fabric" {
  tenant_id = "20baf4bc-aad2-491e-973a-8d909ad8c146"
  use_cli   = true
}